From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.expiringdict: Python 3.12 compatibility
Date: Sat, 13 Jul 2024 06:14:26 +0000
Message-ID: <326665.c2226791450@nixpkgs.nixlore.dev>
In-Reply-To: <326665@nixpkgs.nixlore.dev>
References: <326665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326665#issuecomment-2226791450
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you migrate this to the PEP 517 `pyproject = true; build-system = [ setuptools ];` at the same time?
