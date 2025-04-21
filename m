From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-ninja: 0.2.0.2 -> 0.2.0.2-unstable-2025-03-09
Date: Mon, 21 Apr 2025 05:40:52 +0000
Message-ID: <400376.rc2051982953@nixpkgs.nixlore.dev>
In-Reply-To: <400376.patch.266ecbb7569c@nixpkgs.nixlore.dev>
References: <400376@nixpkgs.nixlore.dev> <400376.patch.266ecbb7569c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400376#discussion_r2051982953
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-ninja/package.nix b/pkgs/by-name/xd/xdg-ninja/package.nix
> @@ -5,17 +5,18 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "b3nj5m1n";
>      repo = "xdg-ninja";
> -    rev = "v${version}";
> -    sha256 = "sha256-ASJIFQ/BpZMQGRtw8kPhtMCbXC1eb/X8TWQz+CAnaSM=";
> +    rev = "a964a4a4a9b2e34eb3f684f72f5c751c18b27348";
> +    sha256 = "sha256-rFGVRbjpXBDS8qae9xv9pL6dNlZNN/WYC3taUFK8O2U=";

```suggestion
    hash = "sha256-rFGVRbjpXBDS8qae9xv9pL6dNlZNN/WYC3taUFK8O2U=";
```
Small nitpick
