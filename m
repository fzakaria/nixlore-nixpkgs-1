From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.curl-cffi on `aarch64-darwin`
Date: Mon, 29 Jul 2024 19:38:25 +0000
Message-ID: <320196.c2256755186@nixpkgs.nixlore.dev>
In-Reply-To: <320196@nixpkgs.nixlore.dev>
References: <320196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320196#issuecomment-2256755186
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the error still happen after rebasing on current master? The ld64 update landed yesterday, which should address the code-signing failures.
