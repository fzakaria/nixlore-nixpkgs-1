From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webcord-vencord: Hang and segmentation fault on startup.
Date: Thu, 16 May 2024 14:59:54 +0000
Message-ID: <312208.c2115489658@nixpkgs.nixlore.dev>
In-Reply-To: <312208@nixpkgs.nixlore.dev>
References: <312208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312208#issuecomment-2115489658
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be the vencord patch. 

Logs of `nix run nixpkgs#webcord` are as follows, but unlike `webcord-vencord` the app actually starts.

```
[GPU:133] crashed
[15829:0516/175755.057485:FATAL:gpu_init.cc(578)] Passthrough is not supported, GL is egl, ANGLE is 
[GPU:133] crashed
[15875:0516/175756.953275:FATAL:gpu_init.cc(578)] Passthrough is not supported, GL is egl, ANGLE is 
[GPU:133] crashed
```

Perhaps #312114 would help?
