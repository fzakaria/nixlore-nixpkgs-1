From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-sws-extension: init at 2.12.1
Date: Thu, 20 Feb 2025 20:39:27 +0000
Message-ID: <285832.rc1964306125@nixpkgs.nixlore.dev>
In-Reply-To: <285832.patch.bca4b1c8ac75@nixpkgs.nixlore.dev>
References: <285832@nixpkgs.nixlore.dev> <285832.patch.bca4b1c8ac75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285832#discussion_r1964306125
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaper-sws-extension/package.nix b/pkgs/by-name/re/reaper-sws-extension/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "reaper-sws-extension";
> +  version = "2.12.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "reaper-oss";
> +    repo = "sws";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-aqfyyeE0WM0RCawoC7+7DrAGjCc5qd29nizGAmhH7Nw=";

```suggestion
    hash = "sha256-n4L/5eCKoiQmUNfYxhtgxgflINS9yxr3MUPrrt4YYdY=";
    
```
