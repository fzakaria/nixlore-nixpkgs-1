From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: revert workaround to broken fetchsvn
Date: Tue, 19 Aug 2025 07:04:43 +0000
Message-ID: <359196.c3199494188@nixpkgs.nixlore.dev>
In-Reply-To: <359196@nixpkgs.nixlore.dev>
References: <359196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359196#issuecomment-3199494188
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it probably best to switch back to the primary source, at least for now. So I'll merge this but if some similar access issue occurs in the future then we should reevaluate.
