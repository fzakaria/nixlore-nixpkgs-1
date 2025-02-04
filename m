From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: 1.4.rc2-unstable-2024-05-12 -> 1.4.1
Date: Tue, 04 Feb 2025 19:24:54 +0000
Message-ID: <378848.r2593838144@nixpkgs.nixlore.dev>
In-Reply-To: <378848@nixpkgs.nixlore.dev>
References: <378848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378848#pullrequestreview-2593838144
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Issue in the CI:

```
building '/nix/store/j52q4p3137v4p7da5z8779zdc1c5x34w-clementine-1.4.1.drv'...
Running phase: qtPreHook
Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
error: builder for '/nix/store/j52q4p3137v4p7da5z8779zdc1c5x34w-clementine-1.4.1.drv' failed with exit code 1;
       last 2 log lines:
       > Running phase: qtPreHook
       > Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
       For full logs, run 'nix log /nix/store/j52q4p3137v4p7da5z8779zdc1c5x34w-clementine-1.4.1.drv'.
```
