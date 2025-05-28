From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptpad: fix broken symlink that renders cryptpad unusable
Date: Wed, 28 May 2025 04:12:13 +0000
Message-ID: <410514.c2914849126@nixpkgs.nixlore.dev>
In-Reply-To: <410514@nixpkgs.nixlore.dev>
References: <410514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410514#issuecomment-2914849126
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to have done the trick for x86_64:

> machine # Sheets done loading in 12.422578573226929

I guess I didn't need to push it up as high as 60s, but better have a large margin than flaky tests...
