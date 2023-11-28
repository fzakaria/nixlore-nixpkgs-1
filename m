From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.05] python3Packages.gevent: add patch for CVE-2023-41419
Date: Tue, 28 Nov 2023 16:13:29 +0000
Message-ID: <270159.r1753316256@nixpkgs.nixlore.dev>
In-Reply-To: <270159@nixpkgs.nixlore.dev>
References: <270159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270159#pullrequestreview-1753316256
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build -A python3Packages.gevent.passthru.tests` passes.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
