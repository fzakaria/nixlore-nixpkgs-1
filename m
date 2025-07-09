From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ida-free: Revert to 8.4
Date: Wed, 09 Jul 2025 06:51:50 +0000
Message-ID: <423644.c3051391121@nixpkgs.nixlore.dev>
In-Reply-To: <423644@nixpkgs.nixlore.dev>
References: <423644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423644#issuecomment-3051391121
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think nixpkgs would allow to keep a version that doesn't receive security updates, etc.
This is probably rather something you should maintain out-of-tree yourself, or in the NUR, if you want it.
You should be able to plug the version @ 4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc out of nixpkgs pretty easily.
