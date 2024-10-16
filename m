From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.10.1 -> 0.11.1
Date: Wed, 16 Oct 2024 07:29:06 +0000
Message-ID: <347725.r2371443381@nixpkgs.nixlore.dev>
In-Reply-To: <347725@nixpkgs.nixlore.dev>
References: <347725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347725#pullrequestreview-2371443381
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how separate update commits are handled by hypra/ofborg, but I think it would be better to squash them since we're essentially updating from `0.10.1` to `0.11.1`.

If this was done to include `diff` and `changelog`, we can perhaps combine them in the message:

```
Diff: https://github.com/jeffvli/feishin/compare/v0.10.1...v0.11.1
Changelog:
- https://github.com/jeffvli/feishin/releases/tag/v0.11.0
- https://github.com/jeffvli/feishin/releases/tag/v0.11.1
```
