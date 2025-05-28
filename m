From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-05-18: Python 3.13
Date: Wed, 28 May 2025 00:16:25 +0000
Message-ID: <408185.c2914493694@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185#issuecomment-2914493694
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could rollback and just apply https://github.com/hotdoc/hotdoc/commit/ce57d186464b041b52a6e8e19abdcbe3c407cf82.

Bisecting is annoying with submodules and npm dependencies.

- 0.15.1 is already bad

Possibly related https://github.com/NixOS/nixpkgs/issues/98769#issue-709050062 (the initial idea to build docs).
In https://github.com/NixOS/nixpkgs/pull/306016#issuecomment-2071854249 we bumped to 0.16.0 but it brokle a test and was reverted.
