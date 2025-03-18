From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: disable ghostscript to fix license issue
Date: Tue, 18 Mar 2025 22:43:07 +0000
Message-ID: <391031.c2734895351@nixpkgs.nixlore.dev>
In-Reply-To: <391031@nixpkgs.nixlore.dev>
References: <391031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391031#issuecomment-2734895351
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once ghostscript (AGPL) is included, matplotlib needs to get published under the same license (AGPL).

This premise is incorrect. Matplotlib does not link to ghoscript, it is ran in a separate process.
