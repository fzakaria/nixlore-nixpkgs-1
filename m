From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 12:49:24 +0000
Message-ID: <417811.c2991474780@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2991474780
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The alternative is that on aarch64-linux we disable all of vectorcode's tests that'd use parts of chromadb that import onnxruntime... 😭

Now that I understand the onnxruntime issue is exclusive to the build sandbox, and doesn't affect the package once built, I understand why it wasn't marked as "broken".

It's an awkward situation, but I don't see a better option than just continuing to disable the tests.
