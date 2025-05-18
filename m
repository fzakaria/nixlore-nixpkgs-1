From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] bottles-unwrapped: 51.17 -> 51.21
Date: Sun, 18 May 2025 17:37:37 +0000
Message-ID: <407856.c2889115089@nixpkgs.nixlore.dev>
In-Reply-To: <407856@nixpkgs.nixlore.dev>
References: <407856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407856#issuecomment-2889115089
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this because one patch wasn't updated, using `removeWarningPopup = true` won't compile.
I will manually backport this and https://github.com/NixOS/nixpkgs/pull/408450 once it's merged and once we figure out the issue you linked.
