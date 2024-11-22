From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyobjc-core: init at 10.3.1
Date: Fri, 22 Nov 2024 05:47:08 +0000
Message-ID: <358063.c2492920542@nixpkgs.nixlore.dev>
In-Reply-To: <358063@nixpkgs.nixlore.dev>
References: <358063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358063#issuecomment-2492920542
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pytest can often run unittest tests, I think. Have you tried `pytestCheckHook`?

The short answer: pytest can't run these. I spent a full day trying to make it work with miniscule success. (I could run one or two test modules, tops. The code does non-standard things with how it uses unittest and sets up loading paths. Using the unittestCheckHook was a compromise to not have to use `python setup.py test`.)

I then reverted back to unittest to get a good number of tests working.
