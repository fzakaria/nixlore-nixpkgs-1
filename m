From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.25.0 -> 0.25.1
Date: Thu, 27 Feb 2025 01:06:58 +0000
Message-ID: <385346.rc1972650190@nixpkgs.nixlore.dev>
In-Reply-To: <385346.patch.b343f7a126f0@nixpkgs.nixlore.dev>
References: <385346@nixpkgs.nixlore.dev> <385346.patch.b343f7a126f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385346#discussion_r1972650190
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
> @@ -8,13 +8,13 @@
> [...]
>    pname = "headscale";
> -  version = "0.25.0";
> +  version = "0.25.1";
>  
>    src = fetchFromGitHub {
>      owner = "juanfont";
>      repo = "headscale";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
while we're here and since you're not a bot
