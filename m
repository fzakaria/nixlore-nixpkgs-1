From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Wed, 16 Jul 2025 16:28:42 +0000
Message-ID: <425516.c3079377835@nixpkgs.nixlore.dev>
In-Reply-To: <425516@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#issuecomment-3079377835
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW (Darwin team hat on) I think we could get rid of the `sandbox` question at least. I don’t think I’ve ever paid attention to it. Pretty much inevitable that some packages will fail in the sandbox on macOS as long as it’s not a default.
