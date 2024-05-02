From: "NullTxt" <NullTxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ida-free fails to launch
Date: Thu, 02 May 2024 15:49:14 +0000
Message-ID: <306602.c2090857607@nixpkgs.nixlore.dev>
In-Reply-To: <306602@nixpkgs.nixlore.dev>
References: <306602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306602#issuecomment-2090857607
X-GitHub-Login: NullTxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello I have the same error
> 
> ```
> ./ida64 
> qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
> 
> [1]    148731 IOT instruction (core dumped)  ./ida64
> ```
> 
> I'm on endeavouros with wayland and I installed ida with the .run file on their website

I would suggest trying it with the nix package on unstable
