From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Thu, 10 Jul 2025 20:14:01 +0000
Message-ID: <415884.rc2198630522@nixpkgs.nixlore.dev>
In-Reply-To: <415884.rc2196350981@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev> <415884.rc2196350981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#discussion_r2198630522
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
> @@ -23,8 +24,40 @@
> [...]
> +  defaultConfig = writers.writeYAML "bazaar-config.yaml" {
> +    sections = [
> +      {
> +        title = "Section #1";
> +        subtitle = "The first section";
> +        description = "These are some of my favorite apps!";
> +        rows = 3;
> +        banner = "https://pixls.us/articles/processing-a-nightscape-in-siril/resultat_03_final.jpg";

Yes, but I was just copying what is mentioned in [the README](https://github.com/kolunmi/bazaar/blob/ef1941862469a0e1bb00348e21403db5220e2ed9/README.md#configuring-the-browser)...
