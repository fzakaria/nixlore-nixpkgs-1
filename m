From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerbolyze: init at v3.1.7, gerbonara: init at v1.2.0
Date: Mon, 05 Feb 2024 23:03:52 +0000
Message-ID: <286368.rc1479031391@nixpkgs.nixlore.dev>
In-Reply-To: <286368.rc1479015463@nixpkgs.nixlore.dev>
References: <286368@nixpkgs.nixlore.dev> <286368.rc1479015463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286368#discussion_r1479031391
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +let
> +  pname = "gerbolyze";
> +  version = "v3.1.7";
> +  src = fetchFromGitHub {
> +    owner = "jaseg";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-0iTelSlUJUafclRowwsUAoO44nc/AXaOKXnZKfKOIaE=";

Why would we remove `pname`? It can easily be inherited later and we don’t need to repeat the string. I’m indifferent to the change to `version`.
