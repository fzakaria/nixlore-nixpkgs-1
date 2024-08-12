From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.autologging: remove
Date: Mon, 12 Aug 2024 21:23:04 +0000
Message-ID: <334234.r2234044526@nixpkgs.nixlore.dev>
In-Reply-To: <334234@nixpkgs.nixlore.dev>
References: <334234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334234#pullrequestreview-2234044526
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's set `meta.broken = pythonAtLeast "3.12"` before removing it.
