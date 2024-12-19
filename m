From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] gnomeExtensions.gsconnect: patch also gsconnect-preferences executable script
Date: Thu, 19 Dec 2024 14:52:49 +0000
Message-ID: <366563.c2554431328@nixpkgs.nixlore.dev>
In-Reply-To: <366563@nixpkgs.nixlore.dev>
References: <366563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366563#issuecomment-2554431328
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A gnomeExtensions.gsconnect && ./result/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/gsconnect-preferences 
/nix/store/247fsl6plmb172l3375s7rxg4icr1rd9-gnome-shell-extension-gsconnect-58

(gjs:968308): Gjs-CRITICAL **: 15:52:00.506: JS ERROR: Error: Requiring GIRepository, version none: Typelib file for namespace 'GObject', version '2.0' not found
require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
@gi://GIRepository:3:25


(gjs:968308): Gjs-CRITICAL **: 15:52:00.507: Module file:///home/bf/nixpkgs/result/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/gsconnect-preferences threw an exception

```
