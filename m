From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple-sdk: add hack for C++ issues on `x86_64-darwin`
Date: Thu, 24 Apr 2025 11:46:26 +0000
Message-ID: <397398.c2827329957@nixpkgs.nixlore.dev>
In-Reply-To: <397398@nixpkgs.nixlore.dev>
References: <397398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397398#issuecomment-2827329957
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We agreed to land this optimistically because it almost certainly fixes the underlying issue, almost certainly has minimal‐to‐no fallout, and has built a bunch of stuff but keeps running into other `staging` issues before reaching Qt.
