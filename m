From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rstudio: 2023.09.0+463 -> 2023.12.0+369
Date: Wed, 20 Dec 2023 13:56:17 +0000
Message-ID: <275649.c1864518689@nixpkgs.nixlore.dev>
In-Reply-To: <275649@nixpkgs.nixlore.dev>
References: <275649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275649#issuecomment-1864518689
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build now results in following message:

```
-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/jn4im93rx67cp0z2yzgdr6swyy8f9vwb-RStudio-2023.12.0+369.drv' failed with exit code 1;
       last 10 log lines:
       > -- Looking for group_member
       > -- Looking for group_member - found
       > -- Performing Test HAVE_EXECINFO
       > -- Performing Test HAVE_EXECINFO - Success
       > -- Configured to build DESKTOP
       > -- Found LibR: /nix/store/m3lp6c2vgb6lvznfn8ichz8di4r51s8m-R-4.3.2/lib/R
       > -- Found R: /nix/store/m3lp6c2vgb6lvznfn8ichz8di4r51s8m-R-4.3.2/lib/R
       > -- Found Qt: /nix/store/pq91ai5s5h7nn3l2pa9cbrniw1cszpvj-qmake-hook/bin/qmake
       > -- Packaging RStudio for
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/jn4im93rx67cp0z2yzgdr6swyy8f9vwb-RStudio-2023.12.0+369.drv'.
error: 1 dependencies of derivation '/nix/store/4ldy5gahsal3azl4z8gnyibdqdszzav6-nix-shell.drv' failed to build
```

This is the configuration steps that fails:

```
-- Looking for getpeereid - not found
```

no idea what this is though
