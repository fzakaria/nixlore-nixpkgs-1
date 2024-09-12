From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: 0.2.125 -> 0.3.1
Date: Thu, 12 Sep 2024 15:37:00 +0000
Message-ID: <341306.c2346630738@nixpkgs.nixlore.dev>
In-Reply-To: <341306@nixpkgs.nixlore.dev>
References: <341306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341306#issuecomment-2346630738
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could/Should this be backported? In theory, the version bump from 0.2 to 0.3 would prevent that, but looking at the code changes between the two versions, they're the same types of changes as patch releases to 0.2, and I can't find any breaking changes.

I use fly built from unstable, so if it doesn't get backported it won't affect me, but I figured I'd raise the point in case if it would have an impact on someone else (either pos or neg)
