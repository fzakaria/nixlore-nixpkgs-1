From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Thu, 03 Apr 2025 08:31:13 +0000
Message-ID: <388735.c2774885090@nixpkgs.nixlore.dev>
In-Reply-To: <388735@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#issuecomment-2774885090
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `disabled = pythonAtLeast "3.13"` on the library `cut-cross-entropy`, which solves the issue of `Dynamo is not supported on Python 3.13+`.

`nixpkgs-review` should now work fine.

I will follow up on https://github.com/NixOS/nixpkgs/pull/377785 and remove that limitation when fixed on PyTorch.
