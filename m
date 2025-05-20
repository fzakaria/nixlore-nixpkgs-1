From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runemaster: init at 1.0.0
Date: Tue, 20 May 2025 02:46:39 +0000
Message-ID: <401228.c2892748943@nixpkgs.nixlore.dev>
In-Reply-To: <401228@nixpkgs.nixlore.dev>
References: <401228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401228#issuecomment-2892748943
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm fails to launch with
```
(gjs-console:868638): Gjs-CRITICAL **: 19:42:46.276: JS ERROR: Error: Requiring Gtk, version 4.0: Typelib file for namespace 'Gtk', version '4.0' not found
require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
@gi://Gtk:3:25
```
