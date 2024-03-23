From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.containers.cdi.dynamic.nvidia: EGL broken
Date: Sat, 23 Mar 2024 21:28:39 +0000
Message-ID: <297537.c2016607479@nixpkgs.nixlore.dev>
In-Reply-To: <297537@nixpkgs.nixlore.dev>
References: <297537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297537#issuecomment-2016607479
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, what exactly is there to synchronise? They all appear to use some subdir of /run/opengl-driver/share/

Hi! I tagged you because a potential implication of https://github.com/NixOS/nixpkgs/issues/141803 is that the location of these configs might change in the future, and the current issue is about making `nvidia-container-toolkit` detect those correctly => how ever we solve this for `nvidia-container-toolkit` has to account for the potential move later
