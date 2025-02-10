From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpclient: decouples from gpauth
Date: Mon, 10 Feb 2025 20:51:36 +0000
Message-ID: <380850.c2649208596@nixpkgs.nixlore.dev>
In-Reply-To: <380850@nixpkgs.nixlore.dev>
References: <380850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380850#issuecomment-2649208596
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the two packages were coupled, nixpkgs automation for updates would fail since gpauth would get updated but gpclient would not.
