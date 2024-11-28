From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Thu, 28 Nov 2024 03:35:51 +0000
Message-ID: <350069.c2505199894@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2505199894
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 🤔 .. Really odd, I just tested it on my system and it didn't fail. But I am seeing in the logs while watching the systemd serivce it is saying NVENC support isn't enabled, even though I do indeed have NVENC enabled via `cudaSupport`. Will update when I get Beat Saber up and going to see if I get anything else crazy
> 
> Quick edit: Also really odd too in the GUI, when I restart it, it actually has NVENC greyed out as an option

yeah, that means it didn't build with cuda :/
also restarting in the GUI completely overwrites any and all configs you add. I haven't figured out how to start and stop the server without it though :')

Edit cause I keep forgetting to respond to everything I want to respond to:
> Nov 27 21:28:57 ryzennova wivrn-server[1037389]: nvenc support not enabled
> Nov 27 21:28:57 ryzennova wivrn-server[1036702]: Server exited, exit status 1
> Nov 27 21:28:58 ryzennova wivrn-server[1036702]: Service published: ryzennova

I was getting that in the logs too, my config is pretty much identical except I also define the wivrn json config in mine as well.
