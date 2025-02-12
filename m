From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11 backport] nodejs_22: 22.13.1 -> 22.14.0
Date: Wed, 12 Feb 2025 15:45:15 +0000
Message-ID: <381155.c2654109469@nixpkgs.nixlore.dev>
In-Reply-To: <381155@nixpkgs.nixlore.dev>
References: <381155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381155#issuecomment-2654109469
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I do see the error on `staging-next`, it seems to be a SQLITE regression that was fixed on 3.49.0 (https://sqlite.org/forum/forumpost/00f3aab3d3be9690)
