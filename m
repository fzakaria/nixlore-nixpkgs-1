From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: replace SDL with SDL_compat
Date: Tue, 11 Mar 2025 22:58:25 +0000
Message-ID: <389106.c2715885760@nixpkgs.nixlore.dev>
In-Reply-To: <389106@nixpkgs.nixlore.dev>
References: <389106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389106#issuecomment-2715885760
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I opened #386495 some time ago; it makes SDL_compat use SDL3 under the hood. If we are going to do mass migration then maybe we should merge it first to avoid doing it twice. It may be a bit more risky since sdl2-compat is newer, but I know that Arch Linux already uses this setup so it probably works reasonably well.

This is a good point, but i'd like to break only one thing at a time if possible. But happy to hear other opinions.
