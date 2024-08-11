From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sun, 11 Aug 2024 18:37:09 +0000
Message-ID: <268378.c2282849947@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-2282849947
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Azeirah from my end this is presently on pause.  There's a few review items left, some trivial and some potentially large.  It's also been requested to move this into two separate PRs.  None of the asks are unreasonable but `$life` demands have become sufficiently high. 

I don't have means of testing rcom support but that may change in the next few weeks.  That said, your problem there seems more related to rcom than anything the comfyui Nix package is doing.  If you believe that to be incorrect, then I'd need more info to go off of until I am able to test on my own hardware.
