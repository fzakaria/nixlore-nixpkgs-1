From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiftc: pass -Xcc before -march
Date: Wed, 03 Apr 2024 08:10:04 +0000
Message-ID: <301103.c2033855405@nixpkgs.nixlore.dev>
In-Reply-To: <301103@nixpkgs.nixlore.dev>
References: <301103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301103#issuecomment-2033855405
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't reviewed in depth because I don't know about swift, but I like the approach.  -march tells the compiler to optimise for a specific architecture, so we probably want it for Swift.
