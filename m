From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.weasyprint: 61.2 -> 62.1, tinycss2: 1.2.1 -> 1.3.0, pydyf: 0.9.0 -> 0.10.0
Date: Wed, 22 May 2024 23:42:27 +0000
Message-ID: <313362.c2125950985@nixpkgs.nixlore.dev>
In-Reply-To: <313362@nixpkgs.nixlore.dev>
References: <313362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313362#issuecomment-2125950985
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea why the manual job failed? The logs are so long the page doesn't load for me.

It looks like a timeout - it died at 5h 59m 15s, which is suspiciously close to 6h.
One of the updated packages (or something else in staging) must be used as part of manual generation.
