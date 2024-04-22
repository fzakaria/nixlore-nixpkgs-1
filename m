From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redlib: init at 0.31.0
Date: Mon, 22 Apr 2024 06:34:53 +0000
Message-ID: <292645.c2068594572@nixpkgs.nixlore.dev>
In-Reply-To: <292645@nixpkgs.nixlore.dev>
References: <292645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292645#issuecomment-2068594572
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nixos test was not added to the test list. That caused `redlib.tests` to fail to evaluate. Proposed the change as:
- https://github.com/NixOS/nixpkgs/pull/305925
