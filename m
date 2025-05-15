From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eloquent: init at 1.2
Date: Thu, 15 May 2025 11:27:18 +0000
Message-ID: <406301.c2883484758@nixpkgs.nixlore.dev>
In-Reply-To: <406301@nixpkgs.nixlore.dev>
References: <406301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406301#issuecomment-2883484758
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You introduced a formatting issue.

Also, it fails to run for me (on Wayland):
```
✦ ❯ ./result/bin/re.sonny.Eloquent 

(re.sonny.Eloquent:415731): Gjs-CRITICAL **: 13:26:20.144: JS ERROR: Error: Requiring Soup, version 3.0: Typelib file for namespace 'Soup', version '3.0' not found
require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
@gi://Soup:3:25


(re.sonny.Eloquent:415731): Gjs-CRITICAL **: 13:26:20.144: Module file:///nix/store/gvbac6lr6ypmnmrj2579yb0mzvc9g74b-eloquent-1.2/bin/.re.sonny.Eloquent-wrapped threw an exception
```
