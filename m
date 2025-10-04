From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delugia-code: init at v2404.23
Date: Sat, 04 Oct 2025 21:19:35 +0000
Message-ID: <389348.rc2404172326@nixpkgs.nixlore.dev>
In-Reply-To: <389348.rc2384785720@nixpkgs.nixlore.dev>
References: <389348@nixpkgs.nixlore.dev> <389348.rc2384785720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389348#discussion_r2404172326
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delugia-code/package.nix b/pkgs/by-name/de/delugia-code/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +  meta = {
> +    description = "Cascadia Code with Nerd Fonts";
> +    homepage = "https://github.com/adam7/delugia-code";
> +    changelog = "https://github.com/adam7/delugia-code/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.evythedemon ];
> +    platforms = lib.platforms.all;

i don't really understand the error. it complains about some url being gone. not sure this is specific to darwin, nor that there's anything wrong with the `package.nix`. i just tested it again and it still works on NixOS
