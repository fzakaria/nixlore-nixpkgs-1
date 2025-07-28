From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.2.p37 -> 5.3p0
Date: Mon, 28 Jul 2025 23:08:15 +0000
Message-ID: <422619.c3130094282@nixpkgs.nixlore.dev>
In-Reply-To: <422619@nixpkgs.nixlore.dev>
References: <422619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422619#issuecomment-3130094282
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just apply https://lists.gnu.org/archive/html/bug-readline/2025-07/txtmA7rksnmmi.txt then right? (or maybe just for the readline used by iwd because otherwise we're in for another big staging wait just for that bug)
