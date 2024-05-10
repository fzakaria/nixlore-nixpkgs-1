From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onedriver: doesn't work on KDE plasma - TLS/SSL support not available; install glib-networking
Date: Fri, 10 May 2024 14:17:23 +0000
Message-ID: <308666.c2104691837@nixpkgs.nixlore.dev>
In-Reply-To: <308666@nixpkgs.nixlore.dev>
References: <308666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308666#issuecomment-2104691837
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use the code from [your commit](https://github.com/NixOS/nixpkgs/blob/4c97436473b756ee6d02e58e43de673d367c73fb/pkgs/by-name/on/onedriver/package.nix) in my own config with callPackage gives me
```nix
       error: evaluation aborted with the following error message: 'Function called without required argument "wrapGAppsHook3" at /nix/store/yp43zx2bvb3f7qkfy97z4bmri7i1irdx-source/pkgs/onedriver-his.nix:9, did you mean "wrapGAppsHook" or "wrapGAppsHook4"?'
```

if I use `wrapGAppsHook4` instead of `wrapGAppsHook3` it works perfectly
