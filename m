From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.timy: init at 0.4.2
Date: Tue, 28 May 2024 12:18:45 +0000
Message-ID: <290173.c2135078340@nixpkgs.nixlore.dev>
In-Reply-To: <290173@nixpkgs.nixlore.dev>
References: <290173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290173#issuecomment-2135078340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's worth the effort to manually path the tests into this package as it is rarely updated.

We are mostly concerned about update dependency updates breaking the package. Please run them. If the sdist does not contain them, then just download from GitHub. Also please check if we can just run pytestCheckHook, running them through python setup.py check is deprecated anyway.
