From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ciscoPacketTracer8: fix script modules
Date: Wed, 14 May 2025 18:08:35 +0000
Message-ID: <356289.c2881104709@nixpkgs.nixlore.dev>
In-Reply-To: <356289@nixpkgs.nixlore.dev>
References: <356289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356289#issuecomment-2881104709
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey there. I'm new to nixos and is currently facing an error in ciscoPacketTracer8 - "Required Script Modules do not appear to be running. Please reinstall Cisco Packet Tracer." - at startup. May I know how i should address it? I am running NixOS in qemu. I really want to install it on my main machine, but then I need packettracer for my classes.

Hi @Emman-pip, are you using the stable channel (nixos-24.11)? This PR only applies to unstable channel (nixos-unstable) currently but we can backport it stable.

Also you still should be able to use most of packet tracer's functionality even with that message appearing
