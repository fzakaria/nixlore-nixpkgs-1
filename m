From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Posting: init at 1.10.0
Date: Fri, 02 Aug 2024 18:16:45 +0000
Message-ID: <325971.rc1702175489@nixpkgs.nixlore.dev>
In-Reply-To: <325971.patch.450aab327215@nixpkgs.nixlore.dev>
References: <325971@nixpkgs.nixlore.dev> <325971.patch.450aab327215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325971#discussion_r1702175489
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "textual-autocomplete";
> +  version = "3.0.0a9";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "darrenburns";
> +    repo = "textual-autocomplete";
> +    rev = "bbacfa91bfd9ff006dab8930a8a3fe4ba46853ab";

Mayybe add a comment explaining that this commit target the `version-two` branch
