From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: fix `checkPhase` on case-insensitive filesystems
Date: Sat, 15 Feb 2025 23:13:14 +0000
Message-ID: <380774.c2661141977@nixpkgs.nixlore.dev>
In-Reply-To: <380774@nixpkgs.nixlore.dev>
References: <380774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380774#issuecomment-2661141977
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now [fixed](https://github.com/mikf/gallery-dl/commit/195b52284ab442794d41073bb59261d0d109b317) upstream. Would `fetchpatch` work here?
