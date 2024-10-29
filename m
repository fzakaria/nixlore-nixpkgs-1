From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rain-bittorrent: init at 1.12.17
Date: Tue, 29 Oct 2024 07:05:50 +0000
Message-ID: <335455.rc1820198715@nixpkgs.nixlore.dev>
In-Reply-To: <335455.patch.28b62e18cd63@nixpkgs.nixlore.dev>
References: <335455@nixpkgs.nixlore.dev> <335455.patch.28b62e18cd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335455#discussion_r1820198715
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rain-bittorrent/package.nix b/pkgs/by-name/ra/rain-bittorrent/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "rain";
> +  version = "1.30.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "cenkalti";
> +    repo = "rain";
> +    rev = "v1.13.0";
> +    sha256 = "sha256-pz20vhr3idXja7wYIdVr1dosSpqYiQfeho66rqd718I=";

```suggestion
    hash = "sha256-pz20vhr3idXja7wYIdVr1dosSpqYiQfeho66rqd718I=";
```
