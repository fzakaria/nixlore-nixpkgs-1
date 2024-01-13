From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-hello: init at 0.1.6
Date: Sat, 13 Jan 2024 00:25:16 +0000
Message-ID: <280599.rc1451050613@nixpkgs.nixlore.dev>
In-Reply-To: <280599.patch.9592b073bc4f@nixpkgs.nixlore.dev>
References: <280599@nixpkgs.nixlore.dev> <280599.patch.9592b073bc4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280599#discussion_r1451050613
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwg-hello/package.nix b/pkgs/by-name/nw/nwg-hello/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://github.com/nwg-piotr/nwg-hello";
> +    description = "GTK3-based greeter for the greetd daemon, written in python";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ ];

You're not going to be maintaining this package?
