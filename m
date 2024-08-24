From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.licensesSpdx: mapping from SPDX ID to compatible licenses
Date: Sat, 24 Aug 2024 23:02:06 +0000
Message-ID: <333953.c2308566432@nixpkgs.nixlore.dev>
In-Reply-To: <333953@nixpkgs.nixlore.dev>
References: <333953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333953#issuecomment-2308566432
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh we shouldn't add symbols/functions when other functions already work, but in this case I do agree with both of you that just exposing the SPDX ID mapping would've been the better design from the start, so I think it's fine :)

I took the liberty to push some suggestions directly, I hope you don't mind! Let me know if they look good, then let's merge :rocket:
