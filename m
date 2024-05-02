From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucblogo: init at 6.2.4
Date: Thu, 02 May 2024 20:43:56 +0000
Message-ID: <291621.c2091521779@nixpkgs.nixlore.dev>
In-Reply-To: <291621@nixpkgs.nixlore.dev>
References: <291621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291621#issuecomment-2091521779
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causes `staging` due to use of an alias. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/308612
