From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] slskd: 0.21.1 -> 0.21.3
Date: Mon, 12 Aug 2024 15:43:56 +0000
Message-ID: <334090.r2233427794@nixpkgs.nixlore.dev>
In-Reply-To: <334090@nixpkgs.nixlore.dev>
References: <334090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334090#pullrequestreview-2233427794
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchNuGet on stable doesn't support `hash` (???), it expects `sha256`, so this can't be backported as-is

though #192656 is two years old, I don't see what's happening immediately.
