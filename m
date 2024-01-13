From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: bind dbus session bus into place when privateTmp enabled
Date: Sat, 13 Jan 2024 14:49:10 +0000
Message-ID: <278917.c1890478224@nixpkgs.nixlore.dev>
In-Reply-To: <278917@nixpkgs.nixlore.dev>
References: <278917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278917#issuecomment-1890478224
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`privateTmp` isn't even implemented on stable, so it certainly doesn't make sense to backport a fix for it.
