From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: mark as insecure
Date: Sat, 26 Apr 2025 12:17:27 +0000
Message-ID: <401990.r2795949261@nixpkgs.nixlore.dev>
In-Reply-To: <401990@nixpkgs.nixlore.dev>
References: <401990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401990#pullrequestreview-2795949261
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don’t have the ability to verify this directly but the machine translation of the issue report looks serious given the nature of the software and the fact that it runs as `root`, and the number of corroborating reports seems sufficient to take this seriously. We can roll back if it turns out to be a false alarm (and hopefully when it’s fixed too, of course).

I assume this needs a backport, but won’t merge it until confirmation that the version in stable is expected to be vulnerable as well.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
