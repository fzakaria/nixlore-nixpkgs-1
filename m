From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-lsp-ruff: 1.6.0 -> 2.0.0
Date: Mon, 27 Nov 2023 09:53:51 +0000
Message-ID: <270201.c1827500717@nixpkgs.nixlore.dev>
In-Reply-To: <270201@nixpkgs.nixlore.dev>
References: <270201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270201#issuecomment-1827500717
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the tests fail.
I looked into it and discovered that the called ruff command was not returning any output.
It works when I try to run the tests from a virtual env based setting.
The used `ruff` binary is not the problem as if I force the tests to use it, the tests keep working in the venv.
