From: "Emman-pip" <Emman-pip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ciscoPacketTracer8: fix script modules
Date: Thu, 15 May 2025 00:30:47 +0000
Message-ID: <356289.c2881892728@nixpkgs.nixlore.dev>
In-Reply-To: <356289@nixpkgs.nixlore.dev>
References: <356289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356289#issuecomment-2881892728
X-GitHub-Login: Emman-pip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @Emman-pip, are you using the stable channel (nixos-24.11)? This PR only applies to unstable channel (nixos-unstable) currently but we can backport it stable.
> 
> Also you still should be able to use most of packet tracer's functionality even with that message appearing

Yes, I am currently at the stable channel. Unfortunately, I think the missing scripts are causing some of the browser functionality in packettracer a segfault. Is there any way I can fix that?
