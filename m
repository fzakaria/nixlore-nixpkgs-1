From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librewolf-unwrapped: 138.0.4-1 -> 139.0-1, adopt
Date: Wed, 28 May 2025 22:59:46 +0000
Message-ID: <411847.r2876651423@nixpkgs.nixlore.dev>
In-Reply-To: <411847@nixpkgs.nixlore.dev>
References: <411847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411847#pullrequestreview-2876651423
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Also built and tested successfully.

Added a commit to remove the patch filtering since the patch that was already applied upstream in Firefox was removed from Librewolf. My code was messy anyway.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
