From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Sun, 02 Jun 2024 17:18:42 +0000
Message-ID: <316536.c2143950359@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2143950359
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ToasterUwU, thanks for checking this out - I run 3.11 so didn't even notice the issue. For now going to see if adding `setuptools` to `propagatedBuildInputs` will fix it on our end, otherwise will restrict to Python3.7-3.11 only.

As for long term fix, [this PR against upstream](https://github.com/ultrafunkamsterdam/undetected-chromedriver/pull/1766) seems to follow [the PEP guidance](https://peps.python.org/pep-0632/#migration-advice), so hopefully it gets merged soon.

Thanks again ! Either way will update this PR with a fix in the next hour or so.
