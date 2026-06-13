From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Sat, 13 Jun 2026 12:38:49 +0000
Message-ID: <528046.rc3407963004@nixpkgs.nixlore.dev>
In-Reply-To: <528046.patch.6d0d97dd3c89@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.patch.6d0d97dd3c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r3407963004
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613123849.rbflKtNBwxqQfBDL3vhsPoxgXZuRlbgcxhgwq7b3Ugw@z>

> diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Git primitives for autonomous coding agents";
> +    homepage = "https://github.com/raine/git-surgeon";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ jhol ];
> +    mainProgram = "git-surgeon";

Missing `meta.platforms`, upstream just ships `linux ++ darwin`, so that's probably what we should set as well...
