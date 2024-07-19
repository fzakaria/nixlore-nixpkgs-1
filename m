From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 3.0 -> 6.0
Date: Fri, 19 Jul 2024 12:37:36 +0000
Message-ID: <328308.c2239046747@nixpkgs.nixlore.dev>
In-Reply-To: <328308@nixpkgs.nixlore.dev>
References: <328308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328308#issuecomment-2239046747
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See #292709 for the catch2_3 update. We need to make sure it builds on Darwin.

Good to know. I updated catch2_3 because the sv-lang 6.0 CMakeLists.txt file specifies it, but apparently 3.5.2 still works just fine. Therefore, I've dropped this patch from the PR.

> Why so many rebuilds?

🤷🏻 More things transitively use `catch2_3` than you might expect, I guess. I didn't think it would be so big, either.
