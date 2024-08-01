From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lox: init at 0.12.0
Date: Thu, 01 Aug 2024 15:49:03 +0000
Message-ID: <331174.c2263400796@nixpkgs.nixlore.dev>
In-Reply-To: <331174@nixpkgs.nixlore.dev>
References: <331174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331174#issuecomment-2263400796
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please rename the PR to: `python3Packages.lox: init at 0.12.0` and also make sure there's only one commit in it so that the builds are automatically triggered by the CI ?

As mentioned in [the packaging guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md?rgh-link-date=2024-08-01T09%3A34%3A04Z#contributing-guidelines-contributing-guidelines) for Python, the current naming scheme is correct. I have also squashed this down to a single commit.
