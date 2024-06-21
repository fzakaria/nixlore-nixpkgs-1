From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: 0.20.4 -> 0.21.1
Date: Fri, 21 Jun 2024 20:26:10 +0000
Message-ID: <321496.c2183408511@nixpkgs.nixlore.dev>
In-Reply-To: <321496@nixpkgs.nixlore.dev>
References: <321496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321496#issuecomment-2183408511
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.20.4 has a few problems right now I've addressed in https://github.com/NixOS/nixpkgs/pull/319836
Depending on whether we want to backport 0.21.0 in stable branches, I'd rather merge the fixes first and then update to 0.21.0 -- I have a 0.21 update ready queued up waiting for that other PR to be merged (all but one of the patches in that PR have been merged so there's some cleanup, but that's all there is)

I'm marking this as draft for now s it's not re-open again
