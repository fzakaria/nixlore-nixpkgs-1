From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdl: unstable-2023-04-11 -> unstable-2024-06-10
Date: Mon, 22 Jul 2024 01:50:53 +0000
Message-ID: <328535.c2241895705@nixpkgs.nixlore.dev>
In-Reply-To: <328535@nixpkgs.nixlore.dev>
References: <328535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328535#issuecomment-2241895705
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider adding `passthru.updateScript = unstableGitUpdater { };`
