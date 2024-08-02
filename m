From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Fri, 02 Aug 2024 11:20:49 +0000
Message-ID: <328247.c2265148837@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#issuecomment-2265148837
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my pc is dropping weired errors like this one, when executing nixpkgs-review. I have an H100 in my pc installed, that might be the problem here + and I'm passing it through the sandbox.

Most likely unrelated, jaxlib doesn't use triton it implements its own xla-based thing
