From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kaidan: 0.8.0 -> 0.9.1
Date: Sat, 16 Dec 2023 21:25:22 +0000
Message-ID: <274823.rc1428930875@nixpkgs.nixlore.dev>
In-Reply-To: <274823.patch.dbacc08f0a70@nixpkgs.nixlore.dev>
References: <274823@nixpkgs.nixlore.dev> <274823.patch.dbacc08f0a70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274823#discussion_r1428930875
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libomemo-c/package.nix b/pkgs/by-name/li/libomemo-c/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "libomemo-c";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dino";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-GvHMp0FWoApbYLMhKfNxSBel1xxWWF3TZ4lnkLvu2s4=";

```suggestion
    hash = "sha256-GvHMp0FWoApbYLMhKfNxSBel1xxWWF3TZ4lnkLvu2s4=";
```
