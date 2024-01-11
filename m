From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scout: init at 0.15.1
Date: Thu, 11 Jan 2024 23:30:19 +0000
Message-ID: <280224.rc1449529261@nixpkgs.nixlore.dev>
In-Reply-To: <280224@nixpkgs.nixlore.dev>
References: <280224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280224#discussion_r1449529261
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/scout/default.nix b/pkgs/tools/networking/scout/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-9SimePyBUXXfT4+ZtciQMaoyXpyKi9D3LTwud8QMJ6w=";
> +  };
> +
> +  vendorHash = "sha256-reoE3WNgulREwxoeGFEN1QONZ2q1LHmQF7+iGx0SGTY=";
> +
> +  meta = with lib; {
> +    description = "Lightweight URL fuzzer and spider: Discover a web server's undisclosed files, directories and VHOSTs ";

```suggestion
    description = "Lightweight URL fuzzer and spider: Discover a web server's undisclosed files, directories and VHOSTs";
```
