From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex-oidc: 2.37.0 -> 2.38.0
Date: Tue, 30 Jan 2024 22:07:46 +0000
Message-ID: <283991.rc1472031441@nixpkgs.nixlore.dev>
In-Reply-To: <283991.rc1468085022@nixpkgs.nixlore.dev>
References: <283991@nixpkgs.nixlore.dev> <283991.rc1468085022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283991#discussion_r1472031441
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dex/default.nix b/pkgs/servers/dex/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +    sha256 = "sha256-nk6llGXJSUA8BWz3S320klMJkOI9BE5oiKgPTuNZVyM=";
>    };
>  
> -  vendorHash = "sha256-sSn3qpbo04DjyPD+Ogx9JUdJ/++fNYb0bAmudQjchQ0=";
> +  vendorHash = "sha256-yQaoRV6nMHHNpyc2SgyYGJaeIR72dNAh1U3bPHlYEws=";
>  
>    subPackages = [
>      "cmd/dex"

yknow what, let's merge this and update ldflags in another PR since this one was opened by a bot.
