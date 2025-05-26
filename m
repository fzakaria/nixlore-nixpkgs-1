From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-cursor: 0.49.6 -> 0.50.5
Date: Mon, 26 May 2025 03:54:20 +0000
Message-ID: <408257.c2908442738@nixpkgs.nixlore.dev>
In-Reply-To: <408257@nixpkgs.nixlore.dev>
References: <408257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408257#issuecomment-2908442738
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it 'normal' for `code-cursor.passthru.tests on x86_64-darwin` to take over 6 days to complete?

There are no passthru tests in this derivation. Something else must be hanging that builder.
