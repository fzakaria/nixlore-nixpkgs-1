From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nox: Remove optional dependencies from testing
Date: Tue, 10 Dec 2024 05:40:16 +0000
Message-ID: <363779.c2530464512@nixpkgs.nixlore.dev>
In-Reply-To: <363779@nixpkgs.nixlore.dev>
References: <363779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363779#issuecomment-2530464512
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and was not something I saw building this change against master

Yeah I'm not able to reproduce this on master either. I'm guessing it's a staging issue

Could you try rebasing onto master? I think the rebuild count here would be fine
