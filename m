From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Firefox: 128.0.3 -> 129.0; Firefox-128-ESR: 128.0esr -> 128.1.0esr; Firefox-115-ESR: 115.13.0esr -> 115.14.0esr
Date: Tue, 06 Aug 2024 05:49:08 +0000
Message-ID: <332608.rc1704943673@nixpkgs.nixlore.dev>
In-Reply-To: <332608.patch.a64d6e63151b@nixpkgs.nixlore.dev>
References: <332608@nixpkgs.nixlore.dev> <332608.patch.a64d6e63151b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332608#discussion_r1704943673
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -96,14 +96,14 @@
>  
>    firefox-esr-128 = buildMozillaMach rec {
>      pname = "firefox";
> -    version = "128.0esr";
> +    version = "128.1.0esr";

```
error: builder for '/nix/store/mcyiqd84495bc8yphpn7h5vllw343qkv-firefox-128.1.0esr.source.tar.xz.drv' failed with exit code 1;
       last 10 log lines:
       >  38  535M   38  207M    0     0  6051k      0  0:01:30  0:00:35  0:00:55 6198k
       > curl: (92) HTTP/2 stream 1 was not closed cleanly: INTERNAL_ERROR (err 2)
       >
       > trying https://archive.mozilla.org/pub/firefox/releases/128.1.0esr/source/firefox-128.1.0esr.source.tar.xz
       > ** Resuming transfer from byte position 217279485
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >  75  328M   75  248M    0     0  8310k      0  0:00:40  0:00:30  0:00:10 8625k
       > curl: (92) HTTP/2 stream 1 was not closed cleanly: INTERNAL_ERROR (err 2)
       > error: cannot download firefox-128.1.0esr.source.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/mcyiqd84495bc8yphpn7h5vllw343qkv-firefox-128.1.0esr.source.tar.xz.drv'.
```

maybe it's just my part of the world ?
