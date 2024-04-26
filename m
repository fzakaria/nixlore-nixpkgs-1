From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1oom: 1.0 -> 1.8.1, added update script
Date: Fri, 26 Apr 2024 06:01:22 +0000
Message-ID: <306860.rc1580516246@nixpkgs.nixlore.dev>
In-Reply-To: <306860.patch.b691e327f252@nixpkgs.nixlore.dev>
References: <306860@nixpkgs.nixlore.dev> <306860.patch.b691e327f252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306860#discussion_r1580516246
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/1oom/default.nix b/pkgs/games/1oom/default.nix
> @@ -1,29 +1,33 @@
> [...]
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-+HwSykSyAGHtITVOu4nIG87kWwVxGyFXb/NRSjhWlvs=";
> +  src = fetchFromGitHub {
> +    owner = "1oom-fork";
> +    repo = "1oom";
> +    rev = "refs/tags/f${version}";
> +    sha256 = "sha256-sBVcPR4+MDjyOLgrB4VcVy0cDyyG5MVY9vNhWwqAhBA=";

```suggestion
    hash = "sha256-sBVcPR4+MDjyOLgrB4VcVy0cDyyG5MVY9vNhWwqAhBA=";
```
