From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jira: fix build
Date: Tue, 11 Feb 2025 00:19:33 +0000
Message-ID: <380909.c2649546490@nixpkgs.nixlore.dev>
In-Reply-To: <380909@nixpkgs.nixlore.dev>
References: <380909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380909#issuecomment-2649546490
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `postPatch` and add `pytest-cov-stub` to `nativeCheckInputs` instead.
