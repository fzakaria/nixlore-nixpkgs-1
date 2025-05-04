From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Sun, 04 May 2025 09:15:13 +0000
Message-ID: <384838.c2849101011@nixpkgs.nixlore.dev>
In-Reply-To: <384838@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#issuecomment-2849101011
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofalvai Do we know what's up with the x86_64-darwin failure? Is that due to a test? Did you check? Your aarch64-darwin machine should be able to build that, right? Does it do with the sandbox?

I'll try to test tomorrow and would be happy to merge once we have an explanation for that failing check.
