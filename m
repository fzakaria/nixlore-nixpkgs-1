From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsr: init at 0.2.0; maintainers: add ddogfoodd
Date: Thu, 08 May 2025 18:36:46 +0000
Message-ID: <405312.rc2080272429@nixpkgs.nixlore.dev>
In-Reply-To: <405312.patch.10daba1cf160@nixpkgs.nixlore.dev>
References: <405312@nixpkgs.nixlore.dev> <405312.patch.10daba1cf160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405312#discussion_r2080272429
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsr/package.nix b/pkgs/by-name/ls/lsr/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://tangled.sh/@rockorager.dev/lsr";
> +    description = "ls but with io_uring";
> +    changelog = "https://tangled.sh/@rockorager.dev/lsr/tags";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ddogfoodd ];
> +    inherit (zig.meta) platforms;

I'm not sure this is correct, as Zig is currently labeled for all unix systems, but I'm unsure this works for Apple, or the various other BSDs. At least based upon a cursory scan of the source.
