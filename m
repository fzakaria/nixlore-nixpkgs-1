From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Tue, 05 Nov 2024 12:26:04 +0000
Message-ID: <351933.rc1829265491@nixpkgs.nixlore.dev>
In-Reply-To: <351933.patch.a5e0fd7bc444@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.patch.a5e0fd7bc444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1829265491
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/marytts.nix b/nixos/modules/services/audio/marytts.nix
> @@ -0,0 +1,164 @@
> [...]
> +      default = [ ];
> +      example = lib.literalExpression ''
> +        [
> +          (pkgs.writeTextFile {
> +            name = "userdict-en_US";
> +            destination = "/userdict-en_US.txt";
> +            text = '''
> +              amogus | V ' m O U g @ s

Maybe a slightly less funny example for the docs.
What about Nix, NixOS or nixpkgs pronunciation? :)

(Or you can leave it as-is)

Could also do with a local path maybe? `/some/path/file.txt`
