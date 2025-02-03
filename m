From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foundationdb: segmentation faults in stable (24.11) and unstable, and issues in service module
Date: Mon, 03 Feb 2025 12:48:19 +0000
Message-ID: <378888.c2630855484@nixpkgs.nixlore.dev>
In-Reply-To: <378888@nixpkgs.nixlore.dev>
References: <378888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378888#issuecomment-2630855484
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm struggling with this issue also.

I've started a draft PR, and I pulled in your service module fixes as https://github.com/NixOS/nixpkgs/pull/379091/commits/38094644a6289237dbcc63f7694962550ceca4fa; @PaulGrandperrin I hope that's acceptable.

I will continue to try and trace the coredump and fix in that PR, but feel free to propose an alternate course.
