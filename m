From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhk-agent: 4.1.0 -> 5.1.0
Date: Sat, 08 Feb 2025 14:02:27 +0000
Message-ID: <322940.c2645722430@nixpkgs.nixlore.dev>
In-Reply-To: <322940@nixpkgs.nixlore.dev>
References: <322940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322940#issuecomment-2645722430
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao is there something I can do to help get this merged? 

Ideally we should fix the annoying `chmod` problem before merging. Problem is the nodejs copy directory api doesn't have an option for NOT preserving the permission bits so it's not like an one-line fix.

> I've been running 5.0.2 since it got released without issue (except having to `chmod` some stuff in `~/.config/uhk-agent/`), so I think this version is working well enough for release

I've being doing the same...
