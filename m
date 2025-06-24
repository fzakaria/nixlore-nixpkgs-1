From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensnitch{,-ui,ebpf}: is very broken
Date: Tue, 24 Jun 2025 16:23:46 +0000
Message-ID: <419093.c3001128525@nixpkgs.nixlore.dev>
In-Reply-To: <419093@nixpkgs.nixlore.dev>
References: <419093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419093#issuecomment-3001128525
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, was something else. Adding capabilities made the test pass, though those errors are still present. And it is still using `Process monitor method audit`. But, with this now succeeding, i can move on to cleanup and upstreaming!
