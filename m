From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add `glibcxxassertions` hardening flag
Date: Sun, 08 Jun 2025 15:59:30 +0000
Message-ID: <414987.c2954151627@nixpkgs.nixlore.dev>
In-Reply-To: <414987@nixpkgs.nixlore.dev>
References: <414987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414987#issuecomment-2954151627
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So.. we probably *could*, but that would involve putting the logic into cc-wrapper's `default.nix`, and I've been trying to move logic *out of* cc-wrapper into the compiler derivation passthrus. And that's what I'd consider a "nice" way of doing it - having the c++ library derivation self-report unsupported flags. `libstdc++` doesn't even have an identifiable package to annotate this onto.
