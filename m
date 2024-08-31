From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeromq: enable curve support
Date: Sat, 31 Aug 2024 23:56:13 +0000
Message-ID: <338064.c2323075353@nixpkgs.nixlore.dev>
In-Reply-To: <338064@nixpkgs.nixlore.dev>
References: <338064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338064#issuecomment-2323075353
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built `pyzmq`, `zmqpp`, `cppzmq`, `azmq`, `czmq`, `ffmpeg.override { withZmq = true; }` on macos 12 x86_64 successfully.

(the world's trying to tell you something when you've got that many wrapper libraries)
