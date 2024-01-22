From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Mon, 22 Jan 2024 10:28:52 +0000
Message-ID: <282143.c1903689474@nixpkgs.nixlore.dev>
In-Reply-To: <282143@nixpkgs.nixlore.dev>
References: <282143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282143#issuecomment-1903689474
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       error: attribute 'system-monitor' missing

       at /ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-1/nixos/tests/gnome-extensions.nix:82:33:

           81|     # Extensions like dash-to-dock and dash-to-panel cannot be enabled at the same time.
           82|     testExtensions = map (name: pkgs.gnomeExtensions.${name}.extensionUuid) [
             |                                 ^
           83|       "appindicator"
       Did you mean system-monitor-2?
```
