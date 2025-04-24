From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] paretosecurity: 0.1.3 -> 0.1.9
Date: Thu, 24 Apr 2025 08:47:36 +0000
Message-ID: <400574.c2826838839@nixpkgs.nixlore.dev>
In-Reply-To: <400574@nixpkgs.nixlore.dev>
References: <400574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400574#issuecomment-2826838839
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's going to be too much work to revert the changes to Go code in recent releases to make the build pass on 24.11. So, `paretosecurity` stays on 0.1.3. for 24.11, especially since 25.05 is just around the corner, and there are not build problems there.
