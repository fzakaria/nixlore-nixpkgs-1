From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Second monitor stops working after nvidia update
Date: Sun, 21 Jul 2024 11:42:51 +0000
Message-ID: <324252.c2241579167@nixpkgs.nixlore.dev>
In-Reply-To: <324252@nixpkgs.nixlore.dev>
References: <324252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324252#issuecomment-2241579167
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://streamable.com/ylmvi5
> 
> I still get this issue even after trying the non-flake fix

@SpiderUnderUrBed Interesting, I'm not sure if you have the same issue. For me one of the monitors act like it is not connected, while other monitors work as before (eg. display manager shows up). For you it gets stuck at Reached target Graphical Interface. I had a similar issue months before, but only on my laptop. Temporary solution was rolling back, and it got fixed after a few updates, but I never knew what was the cause.
