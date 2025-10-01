From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionbalance: init at 0.2.4
Date: Wed, 01 Oct 2025 07:29:01 +0000
Message-ID: <418363.rc2393697097@nixpkgs.nixlore.dev>
In-Reply-To: <418363.rc2393689289@nixpkgs.nixlore.dev>
References: <418363@nixpkgs.nixlore.dev> <418363.rc2393689289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418363#discussion_r2393697097
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "0.2.4";
> +
> +  pyproject = true;
> +  src = fetchFromGitLab {
> +    domain = "gitlab.torproject.org";
> +    owner = "tpo";
> +    repo = "onion-services/onionbalance";
> +    rev = version;

my bad, thanks!
