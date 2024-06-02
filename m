From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli (aarch64-darwin)
Date: Sun, 02 Jun 2024 14:55:46 +0000
Message-ID: <315667.c2143888899@nixpkgs.nixlore.dev>
In-Reply-To: <315667@nixpkgs.nixlore.dev>
References: <315667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315667#issuecomment-2143888899
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried adding `xcrun` to inputs

To me the logs look like xcrun is only run if an error occurs.
