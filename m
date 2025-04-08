From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-groups: don't allocate coinciding subuid ranges with autoSubUidGidRange
Date: Tue, 08 Apr 2025 09:59:52 +0000
Message-ID: <386501.c2785899361@nixpkgs.nixlore.dev>
In-Reply-To: <386501@nixpkgs.nixlore.dev>
References: <386501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386501#issuecomment-2785899361
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree going with option number 1 is the best option here, and gate the warning behind `system.stateVersion` so that new systems that would have been affected with the old behaviour does not emit warnings.
I'd like for some other people to chime in on whether that's an acceptable solution or not.

Code changes LGTM. I've been trying this PR out on my systems (all non-affected) and haven't had any issues.
