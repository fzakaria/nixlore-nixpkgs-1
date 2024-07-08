From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binwalk, diffoscope: update after Python 3.12
Date: Mon, 08 Jul 2024 20:00:57 +0000
Message-ID: <325623.c2215111546@nixpkgs.nixlore.dev>
In-Reply-To: <325623@nixpkgs.nixlore.dev>
References: <325623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325623#issuecomment-2215111546
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that behavioural change in `binwalk` benign? I’m curious as to why a Python upgrade and an import internals change would lead to it finding more binaries.
