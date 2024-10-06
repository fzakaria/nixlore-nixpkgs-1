From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: mark as known vulnerable
Date: Sun, 06 Oct 2024 20:01:15 +0000
Message-ID: <346797.c2395565888@nixpkgs.nixlore.dev>
In-Reply-To: <346797@nixpkgs.nixlore.dev>
References: <346797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346797#issuecomment-2395565888
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bochs has an explicit security barrier; it emulates a whole system in a sandbox. Every piece of hardware is emulated.

Game console emulators OTOH are closer to that "thin layer" approach of WINE; translating i.e. console-specific graphics to native Vulkan or maps filesystem syscalls to directly accessing some directory on disk (no filesystem image with emulated storage devices or anything).   
CPU emulation is also frequently made to be fast, not correct or complete because its purpose is to function well enough to run existing games, not any possible program.
