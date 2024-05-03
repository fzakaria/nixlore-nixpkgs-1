From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Fri, 03 May 2024 18:38:15 +0000
Message-ID: <308801.c2093558900@nixpkgs.nixlore.dev>
In-Reply-To: <308801@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#issuecomment-2093558900
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing to keep in mind is the existence of #307562.

I did see that issue. I haven't tested against https://github.com/NixOS/nixpkgs/pull/307562#issuecomment-2087015893 yet, but I'll do so shortly and paste the results. I started this PR as a 1-to-1 port of the perl code, so I'm "hoping" that this issue is also present in this PR, then they can be addressed together.

> port the fstab handling to the same logic the .mount unit uses.

That sounds great, I believe the logic was if any of the mount options change (and nothing else changed), reload the unit, otherwise restart it?

> I don't think we should rush this before 24.05 branch-off.

Definitely no rush
