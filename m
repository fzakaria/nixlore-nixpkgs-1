From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python312Packages.vllm: 0.5.3.post1 -> 0.6.3.post1; add aarch64-linux support
Date: Sun, 02 Feb 2025 11:05:21 +0000
Message-ID: <351805.c2629347206@nixpkgs.nixlore.dev>
In-Reply-To: <351805@nixpkgs.nixlore.dev>
References: <351805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351805#issuecomment-2629347206
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there may be a bunch of extra stuff in my PR, but I'll pull it out and open a new one soon.

Please do create a new one where you merge your changes and changes from https://github.com/NixOS/nixpkgs/pull/359609 + there is now vllm 0.7.1

I also extracted new packages (compressed-tensors, mistral-common, partial-json-parser) into a separate PR https://github.com/NixOS/nixpkgs/pull/378782 which I have already merged, so you do not have to add them to this new PR.
