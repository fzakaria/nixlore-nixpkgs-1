From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: Format `nixfmt` command prominently
Date: Sun, 19 Jan 2025 14:51:24 +0000
Message-ID: <373939.c2600892856@nixpkgs.nixlore.dev>
In-Reply-To: <373939@nixpkgs.nixlore.dev>
References: <373939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373939#issuecomment-2600892856
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting up nixfmt as a pre-commit hook might help. At least eventually, when all files have been formatted once. Right now, you'd end up with random reformats all the time.
