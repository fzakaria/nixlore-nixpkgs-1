From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: actually run go tests
Date: Tue, 18 Jun 2024 19:40:11 +0000
Message-ID: <320085.c2176828473@nixpkgs.nixlore.dev>
In-Reply-To: <320085@nixpkgs.nixlore.dev>
References: <320085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320085#issuecomment-2176828473
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decided to patch it instead of skipping. That way, it's harder to forget when `7.0.5` is released, since the patch will no longer apply and will abort the build.
