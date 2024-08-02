From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7-full: Enable xev{d,e} on Darwin systems
Date: Fri, 02 Aug 2024 17:29:57 +0000
Message-ID: <328428.c2265844111@nixpkgs.nixlore.dev>
In-Reply-To: <328428@nixpkgs.nixlore.dev>
References: <328428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328428#issuecomment-2265844111
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don‘t think `-full` is intended to be that literal. FFmpeg supports a mind‐boggling number of libraries of wildly varying quality and usefulness and I at least hope it’s not unintentional that there are plenty of them that aren’t exposed in our package definition at all. My assumption is that it is just meant to be “all the libraries you could reasonably expect to want to use”, which isn’t really that much more porous than “all the libraries the common cases want”.
