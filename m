From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python_module/fastapi does not expose the CLI program
Date: Sun, 07 Jul 2024 17:37:53 +0000
Message-ID: <311161.c2212518801@nixpkgs.nixlore.dev>
In-Reply-To: <311161@nixpkgs.nixlore.dev>
References: <311161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311161#issuecomment-2212518801
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the approach using `python3Packages.fastapi` is better indeed.
What confuses me is that it is not called `fastapi-cli` just like [the pypi package](https://pypi.org/project/fastapi-cli/)
