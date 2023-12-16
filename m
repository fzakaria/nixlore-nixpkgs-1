From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 27.3.5 -> 28.1.0
Date: Sat, 16 Dec 2023 17:39:20 +0000
Message-ID: <274692.c1858879402@nixpkgs.nixlore.dev>
In-Reply-To: <274692@nixpkgs.nixlore.dev>
References: <274692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274692#issuecomment-1858879402
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to build iosevka locally with this patch I get this error:

```
error: builder for '/nix/store/6c50z4w9f777gs5qrf8qr6rh2dmm2x7b-iosevka-28.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: configurePhase
       > Running phase: buildPhase
       >
       > > @iosevka/monorepo@28.0.0 build
       > > verda -f verdafile.mjs --jCmd=16 --verbose=9 ttf::iosevka
       >
● Note Invalidating build journal due to self-tracking.
× Fail Build plan for 'iosevka' not found.
       >         -- Possible reason: Config file 'private-build-plans.toml' does not exist.
Building process terminated.
       For full logs, run 'nix log /nix/store/6c50z4w9f777gs5qrf8qr6rh2dmm2x7b-iosevka-28.0.0.drv'.
```
