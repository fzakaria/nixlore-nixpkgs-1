From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.equinox: 0.11.12 -> 0.12.1
Date: Fri, 28 Mar 2025 23:44:19 +0000
Message-ID: <394109.c2762866697@nixpkgs.nixlore.dev>
In-Reply-To: <394109@nixpkgs.nixlore.dev>
References: <394109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394109#issuecomment-2762866697
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > Check whether the following modules can be imported: stable_baselines3
       > mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: '/homeless-shelter'
       > Matplotlib created a temporary cache directory at /build/matplotlib-gcc1fcyl because there was an issue with the default path (/homeless-shelter/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > Disabled tests path glob "test_fps_logger" does not match any paths. Aborting
       For full logs, run 'nix log /nix/store/a8aya58qkani2mhqjj27545x3mjf3drn-python3.12-stable-baselines3-2.6.0.drv'.
```
