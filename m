From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-cli-linux: 1.9.0 -> 1.9.1
Date: Thu, 09 Jan 2025 16:49:30 +0000
Message-ID: <372411.rc1909152847@nixpkgs.nixlore.dev>
In-Reply-To: <372411.patch.be7ebc6c8bba@nixpkgs.nixlore.dev>
References: <372411@nixpkgs.nixlore.dev> <372411.patch.be7ebc6c8bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372411#discussion_r1909152847
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify-cli-linux/package.nix b/pkgs/by-name/sp/spotify-cli-linux/package.nix
> @@ -1,12 +1,14 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-YW9HLcy50d44TRUEEkWAd92Gr2sTpRiu/w/bhF+LdBM=";
> +  src = fetchFromGitHub {
> +    owner = "pwittchen";
> +    repo = "spotify-cli-linux";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
