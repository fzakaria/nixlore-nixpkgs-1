From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Mon, 17 Feb 2025 20:18:04 +0000
Message-ID: <362637.r2621893173@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#pullrequestreview-2621893173
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

RStudio server and desktop build and run well for me on x86_64-linux.

I got a few errors in the terminal for the desktop version, not sure if it's relevant, but I copy it below. As mentioned before, it was working fine, so looks good to me. Great work with the Electron build! \o/

```
[72802:0217/211223.395160:ERROR:gl_factory.cc(113)] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default)].
[72802:0217/211223.398717:ERROR:viz_main_impl.cc(166)] Exiting GPU process due to errors during initialization
[72849:0217/211224.204516:ERROR:gl_factory.cc(113)] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default)].
[72849:0217/211224.207168:ERROR:viz_main_impl.cc(166)] Exiting GPU process due to errors during initialization
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
(electron) 'webContents.clearHistory' is deprecated and will be removed. Please use 'webContents.navigationHistory.clear' instead.
```

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
