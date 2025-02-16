From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 16 Feb 2025 16:07:21 +0000
Message-ID: <369283.c2661501015@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2661501015
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please let me know if the maintaining script looks fine. I will need to regenerate the toml file before merge.

Sorry for the delay. I just went through the Python script, and it looks alright.

Some questions:

- Does the script always re-generate `typst-packages-from-universe.toml` from scratch? How much time would it take for each generation? The pre-fetching could be quite expensive, and we could consider reusing part of the previous hashes in future PRs.
- The script seems run in parallel, which is beneficial performance-wise. What is the approximate RAM consumption?
