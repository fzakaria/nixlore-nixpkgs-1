From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Sun, 01 Dec 2024 03:38:10 +0000
Message-ID: <341095.c2509552180@nixpkgs.nixlore.dev>
In-Reply-To: <341095@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#issuecomment-2509552180
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the rationale for pyproject = false?

I find it to be more technically correct and less likely to break in the future

...but the documentation is sorta vague with it saying "you ***can*** use `pyproject = true` even if the package only has a setup.py" rather than you *should* -- plus it mentions the method I'm suggesting here right after. So it can go either way, totally up to you :)
