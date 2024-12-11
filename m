From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRCT2 0.4.11 can't play the new title screen music
Date: Wed, 11 Dec 2024 23:12:39 +0000
Message-ID: <315875.c2537391250@nixpkgs.nixlore.dev>
In-Reply-To: <315875@nixpkgs.nixlore.dev>
References: <315875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315875#issuecomment-2537391250
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just spent some time digging into this. The root cause seems to be that OpenRCT2 does not honor the assets directory. I tried some small changes to the code base to tinker with this, but since each rebuild takes almost thirty minutes on my laptop, I am not very motivated going further. Thus, more eyes and testers on this are highly appreciated.
