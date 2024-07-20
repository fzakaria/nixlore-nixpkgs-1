From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] libmicrohttpd: init at 1.0.1
Date: Sat, 20 Jul 2024 06:59:38 +0000
Message-ID: <328364.c2240966841@nixpkgs.nixlore.dev>
In-Reply-To: <328364@nixpkgs.nixlore.dev>
References: <328364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328364#issuecomment-2240966841
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Despite the title, this switches the default version from 0.9.77 to 1.0.1. Not sure that's suitable for stable.

Ugh, that's not good. @panicgh: Please keep "pkg: init at ..." commits side effect free. The version bump should be a separate commit.
