From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 4.0.0-unstable-2024-12-06
Date: Sat, 07 Dec 2024 16:09:58 +0000
Message-ID: <362352.c2525228592@nixpkgs.nixlore.dev>
In-Reply-To: <362352@nixpkgs.nixlore.dev>
References: <362352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362352#issuecomment-2525228592
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work on this, it is much appreciated!

> This is really far from perfect, but at least it builds. I am not sure if v4 so WIP or I packaged it badly

Unfortunately it seems to be a combination of both. I have also tried building VLC 4 on a more traditional distro (in a VM), and while it is a bit weird, it can at least play videos. On NixOS (on bare metal) it just crashes with the following error:
```
[00007dd60a5fe628] xcb generic error: window not available
wp_viewporter#58: error 0: the specified surface already has a viewport
```

I should really give this a look at some point, there are also other nixpkgs-only issues in VLC 3 already that seem to be related to incorrect interaction with external libraries.

A small nit at last: 4.0.0-unstable-* is not really following the version convention here, since there is no 4.0.0 release. It is probably debatable whether it should be 3.0.0-unstable-* or 0-unstable-*.
