From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.*: update
Date: Fri, 18 Jul 2025 13:10:16 +0000
Message-ID: <417593.c3089440168@nixpkgs.nixlore.dev>
In-Reply-To: <417593@nixpkgs.nixlore.dev>
References: <417593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417593#issuecomment-3089440168
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xkeyboard-config 2.45 seems to have broken the `us mac` layout (replacing grave and tilde with section and plusminus). 

This change was reverted in:
https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/commit/11dbaeb23d06c0d21efe538c90b44ffc8fc3a071

But has not been released yet
