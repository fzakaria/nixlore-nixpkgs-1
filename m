From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: 2024a -> 2024b
Date: Thu, 12 Sep 2024 05:50:51 +0000
Message-ID: <339913.c2345328771@nixpkgs.nixlore.dev>
In-Reply-To: <339913@nixpkgs.nixlore.dev>
References: <339913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339913#issuecomment-2345328771
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reported failure looks darwin-specific (`curl` presence in the build closure?). I'll see how easy it is to trick darwin not to run network tests.

Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/341307
