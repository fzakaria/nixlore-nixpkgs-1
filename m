From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gocardless-pro: remove nose dependency
Date: Sun, 14 Jul 2024 09:46:39 +0000
Message-ID: <326766.c2227284537@nixpkgs.nixlore.dev>
In-Reply-To: <326766@nixpkgs.nixlore.dev>
References: <326766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326766#issuecomment-2227284537
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Can you handle the PEP 517 migration by replacing the `format` with `pyproject = true;` and switching the `setuptools` dependency to `build-system = [ setuptools ];`?
