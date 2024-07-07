From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] globalprotect-openconnect: add core logic and packages for 2.x releases
Date: Sun, 07 Jul 2024 04:22:48 +0000
Message-ID: <316526.c2212317492@nixpkgs.nixlore.dev>
In-Reply-To: <316526@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526#issuecomment-2212317492
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Thanks for your feedback and assistance with this. I missed the idea of using `inherit` and refactoring into `pkg/by-name` when I was working on this since I was hung up on the `common.nix`. Retested the latest changes locally as well.
