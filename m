From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 10 Jan 2026 20:46:55 +0000
Message-ID: <391574.c3733521780@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#issuecomment-3733521780
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hwaccel is supposed to be for drawing kmscon only.

If you run under kmscon, you have to wrap your graphical sessions with `kmscon-launch-gui` like so:
```sh
kmscon-launch-gui sway
```
