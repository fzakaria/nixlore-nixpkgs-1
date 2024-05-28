From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sysctl: Harden default options
Date: Tue, 28 May 2024 19:06:27 +0000
Message-ID: <312056.r2083652937@nixpkgs.nixlore.dev>
In-Reply-To: <312056@nixpkgs.nixlore.dev>
References: <312056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312056#pullrequestreview-2083652937
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Absolutely not. This is not something you rush through in one commit, every single change on here needs at least a rationale, analysis of potential side effects, and preferably extensive testing. "Prevents blah attack" is not enough.
