From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Sat, 26 Oct 2024 18:54:23 +0000
Message-ID: <349470.rc1817905930@nixpkgs.nixlore.dev>
In-Reply-To: <349470.rc1817844059@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.rc1817844059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1817905930
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/package.nix b/pkgs/by-name/ap/apkeditor/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +    pname = "arsclib";
> +    version = "1.3.5-unstable-2024-10-21"; # 1.3.5 is not new enough for APKEditor
> +    projectName = "ARSCLib";
> +
> +    src = fetchFromGitHub {
> +      owner = "REAndroid";
> +      repo = "ARSCLib";
> +      rev = "ed6ccf00e56d7cce13e8648ad46a2678a6093248";

What I meant was documentation on how you decide which commit of each dep you used and which ones should be used in the future when updating.
