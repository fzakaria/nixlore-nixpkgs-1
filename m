From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove references to deprecated `darwin.libobjc` stub
Date: Tue, 22 Apr 2025 20:47:06 +0000
Message-ID: <400402.r2785333241@nixpkgs.nixlore.dev>
In-Reply-To: <400402@nixpkgs.nixlore.dev>
References: <400402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400402#pullrequestreview-2785333241
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. The packages that are adding libresolv shouldn’t need to do that. Darwin provides libresolv in the SDK (and did even prior to the rework). Fixing that is out of scope for this PR though.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
