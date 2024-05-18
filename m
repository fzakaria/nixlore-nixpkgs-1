From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pillow-jpls: refactor
Date: Sat, 18 May 2024 20:33:48 +0000
Message-ID: <312713.r2064947571@nixpkgs.nixlore.dev>
In-Reply-To: <312713@nixpkgs.nixlore.dev>
References: <312713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312713#pullrequestreview-2064947571
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it intentional to have `nativeCheckInputs = checkInputs = [ pytestCheckHook ]`?
