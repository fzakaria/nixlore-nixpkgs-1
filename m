From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chawan: init at 0-unstable-2024-03-01
Date: Tue, 19 Mar 2024 18:51:58 +0000
Message-ID: <292494.rc1530922532@nixpkgs.nixlore.dev>
In-Reply-To: <292494.rc1530745066@nixpkgs.nixlore.dev>
References: <292494@nixpkgs.nixlore.dev> <292494.rc1530745066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292494#discussion_r1530922532
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  meta = {
> +    description = "Lightweight and featureful terminal web browser";
> +    homepage = "https://sr.ht/~bptato/chawan/";
> +    license = lib.licenses.publicDomain;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ jtbx ];
> +    mainProgram = "cha";

Done, thanks.
