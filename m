From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: init at 0.2.9
Date: Mon, 24 Feb 2025 21:15:52 +0000
Message-ID: <384860.c2679666797@nixpkgs.nixlore.dev>
In-Reply-To: <384860@nixpkgs.nixlore.dev>
References: <384860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384860#issuecomment-2679666797
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @deftdawg, updated. How does it fail on `x86_64-linux`?

Was 404-ing on the source-drv;  I hit a partial on the link (`https://registry.npmjs.org/@anthropic-ai/claude-code/`) and noticed the version bump; wasn't published when I went to the npmjs page...   Reran and it seems good now.
