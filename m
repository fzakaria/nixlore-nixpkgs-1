From: "clemjvdm" <clemjvdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pygerber: init at 2.4.2, pytest-lsp: init at 0.4.3
Date: Sat, 04 Jan 2025 17:21:03 +0000
Message-ID: <359437.c2571360689@nixpkgs.nixlore.dev>
In-Reply-To: <359437@nixpkgs.nixlore.dev>
References: <359437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359437#issuecomment-2571360689
X-GitHub-Login: clemjvdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst Just to be sure before I do this, pygerber documentation states that to run tests one should do:
```
poetry shell
poe run-unit-tests
```
I assumed this wasn't the right way to do this here since this would imply letting poetry manage dependencies. I also tried just installing the required dependencies and doing `poe run-unit-tests` but this requires poetry and nix will only let me use `poetry-core`:
```
error: poetry was promoted to a top-level attribute, use poetry-core to build Python packages
```

Which is why I figured maybe using pytests (which poepoet refers to) directly was the right approach. But in hindsight I'm not sure.
