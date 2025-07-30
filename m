From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Wed, 30 Jul 2025 05:52:02 +0000
Message-ID: <409005.c3134939745@nixpkgs.nixlore.dev>
In-Reply-To: <409005@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#issuecomment-3134939745
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please test if virtualbox works on your system with no modifications and hardening enabled. If not, then try to find out why.

@FriedrichAltheide You have asked several times to do some testing/research in the past. This is time-consuming. I have left a lengthy [comment](https://github.com/NixOS/nixpkgs/pull/409005/files#r2155342492) which I assumed you digested after you had asked for that research. In that comment, I have specifically tested what you are asking for here. I wrote: "So I was unable to enable Hardening, no matter what I had at disposal." Even without *any* modifications, enable=true was broken for me. Fixing this seemed unrelated to my original problem and unrelated to my fix because it did not work in the first place.
