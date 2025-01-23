From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ares-rs: 0.9.0 -> 0.10.0
Date: Thu, 23 Jan 2025 11:04:24 +0000
Message-ID: <344280.rc1926793580@nixpkgs.nixlore.dev>
In-Reply-To: <344280.patch.cd6f445a719c@nixpkgs.nixlore.dev>
References: <344280@nixpkgs.nixlore.dev> <344280.patch.cd6f445a719c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344280#discussion_r1926793580
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ares-rs/default.nix b/pkgs/tools/security/ares-rs/default.nix
> @@ -1,25 +1,26 @@
> [...]
> +  version = "0.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "bee-san";
>      repo = "ares";
> -    rev = "refs/tags/${version}";
> +    rev = "refs/tags/v${version}";
>      hash = "sha256-F+uBGRL1G8kiNZUCsiPbISBfId5BPwShenusqkcsHug=";

Didn't update the source hash. Fix is https://github.com/NixOS/nixpkgs/pull/376080.
