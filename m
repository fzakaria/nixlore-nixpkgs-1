From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Wed, 25 Jun 2025 18:34:25 +0000
Message-ID: <412668.r2959222033@nixpkgs.nixlore.dev>
In-Reply-To: <412668@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#pullrequestreview-2959222033
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some observations.

---

Also just to doubly-double-check, is the code execution feature paid for and unlocked locally e.g. code executes locally? Or is it fully remote service where your code is executed by the librechat team?

https://www.librechat.ai/docs/features/code_interpreter#subscription

Based on the limitations section and the [why paid api section](https://www.librechat.ai/docs/features/code_interpreter#why-a-paid-api) I'm guessing execution is remote.

If it wasn't I'd want to be looking at how things are sandboxed running locally.
