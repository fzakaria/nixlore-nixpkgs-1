From: "luiswirth" <luiswirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing on Wayland is broken with the latest `nixpkgs`
Date: Mon, 17 Jun 2024 00:52:45 +0000
Message-ID: <319500.c2171977950@nixpkgs.nixlore.dev>
In-Reply-To: <319500@nixpkgs.nixlore.dev>
References: <319500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319500#issuecomment-2171977950
X-GitHub-Login: luiswirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: The problem no longer persists for me, after upgrading my system.

~~Screen sharing in OBS is also broken for me. I only get a black screen. This might be the same issue.
I get the following terminal output from OBS~~
```
info: [pipewire] Asking for desktop
info: [pipewire] desktop selected, setting up screencast
info: [pipewire] Server version: 1.0.6
info: [pipewire] Library version: 1.0.6
info: [pipewire] Header version: 1.0.6
info: [pipewire] Created stream 0x3ff032a0
info: [pipewire] Stream 0x3ff032a0 state: "connecting" (error: none)
info: [pipewire] Playing stream 0x3ff032a0
info: [pipewire] Stream 0x3ff032a0 state: "paused" (error: none)
info: [pipewire] Stream 0x3ff032a0 state: "error" (error: no more input formats)
error: [pipewire] Error id:2 seq:11 res:-32 (Broken pipe): no more input formats
```
