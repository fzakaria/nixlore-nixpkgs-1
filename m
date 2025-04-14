From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.growPartition: fix unit crashing for encrypted devices
Date: Mon, 14 Apr 2025 18:49:49 +0000
Message-ID: <398635.c2802650441@nixpkgs.nixlore.dev>
In-Reply-To: <398635@nixpkgs.nixlore.dev>
References: <398635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398635#issuecomment-2802650441
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay but that only solves half of the problem. You also need code to resize the LUKS container.

that's true. but that doesn't work right now anyways, and i don't feel too comfortable taking care of that right now. i'm not very fluent in bash at all but i'd like to fix this at least.
