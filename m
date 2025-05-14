From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drupal: init at 11.1.7, nixos/drupal: init
Date: Wed, 14 May 2025 19:28:44 +0000
Message-ID: <407034.rc2089599310@nixpkgs.nixlore.dev>
In-Reply-To: <407034.rc2089175335@nixpkgs.nixlore.dev>
References: <407034@nixpkgs.nixlore.dev> <407034.rc2089175335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407034#discussion_r2089599310
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "drupal";
> +  version = "11.1.7";
> +
> +  src = fetchFromGitLab {
> +    domain = "git.drupalcode.org";
> +    owner = "project";
> +    repo = "drupal";
> +    rev = "${finalAttrs.version}";

Resolved in the most recent commit.
