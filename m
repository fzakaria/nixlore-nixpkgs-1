From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fntsample: drop
Date: Mon, 21 Apr 2025 19:15:56 +0000
Message-ID: <400549.r2782051886@nixpkgs.nixlore.dev>
In-Reply-To: <400549@nixpkgs.nixlore.dev>
References: <400549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400549#pullrequestreview-2782051886
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Looks like this is only used by a script in the DejaVu fonts repository. Might be a good idea to open an issue upstream, as Debian and others have already removed the old PCRE entirely, but given the level of maintenance I don’t expect this will get fixed, and there’s no Nixpkgs maintainer to take responsibility for the update anyway.

Will merge in a day or so in the absence of objections.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
