From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pygerber: init at 2.4.2, pytest-lsp: init at 0.4.3
Date: Sat, 04 Jan 2025 08:28:02 +0000
Message-ID: <359437.c2570732449@nixpkgs.nixlore.dev>
In-Reply-To: <359437@nixpkgs.nixlore.dev>
References: <359437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359437#issuecomment-2570732449
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. So far you only activated the import check. It would be good to run the real test suite, if the project has one. Add pytestCheckHook (or another hook, depending on the framework) to nativeCheckInputs for that.
