From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] incus: 6.8.0 -> 6.9.0
Date: Fri, 31 Jan 2025 21:45:02 +0000
Message-ID: <376767.c2628452454@nixpkgs.nixlore.dev>
In-Reply-To: <376767@nixpkgs.nixlore.dev>
References: <376767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376767#issuecomment-2628452454
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I've fiddled with my VM to switch the mount to virtiofs and that's solved it for me. Probably not worth worrying about unless anyone else moans - we should be more or less half-way to 25.05 now anyway!

(I think I ended up on non-LTS by accident - at one point I needed a feature not in the previous LTS, and forgot to switch back. This was the first time I noticed, by which time the schema upgrade has happened!)
