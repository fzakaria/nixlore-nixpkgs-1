From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dpkg: 1.22.11 -> 1.22.19
Date: Wed, 04 Jun 2025 12:27:29 +0000
Message-ID: <370245.r2896536957@nixpkgs.nixlore.dev>
In-Reply-To: <370245@nixpkgs.nixlore.dev>
References: <370245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370245#pullrequestreview-2896536957
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am gonna mark it broken on darwin and merge. This is not a git mirror issue, so we can revert the salsa mirror change.

Moreover, it actually fails to build if we fetch it from salsa debian mirror, autotools stuff.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
