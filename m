From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix compiling with clang
Date: Tue, 30 Jul 2024 06:04:10 +0000
Message-ID: <330252.c2257533090@nixpkgs.nixlore.dev>
In-Reply-To: <330252@nixpkgs.nixlore.dev>
References: <330252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330252#issuecomment-2257533090
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I managed to simplify the patch and I am working on upstreaming it.

seems like just removing the `.endfunc` and `.func` is the way to go given they don't do anything. this PR seems to be over-complicating things but i guess yolo
