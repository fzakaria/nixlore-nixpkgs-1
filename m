From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stig: fix evaluation dropping check dependency `python3Packages.asynctest`
Date: Wed, 19 Feb 2025 20:49:47 +0000
Message-ID: <383465.c2669729192@nixpkgs.nixlore.dev>
In-Reply-To: <383465@nixpkgs.nixlore.dev>
References: <383465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383465#issuecomment-2669729192
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the upstream author, [stig no longer has no tests since asynctest died](https://github.com/rndusr/stig/issues/206#issuecomment-2669636320).

Let's also drop `preCheck` and other check-related attributes.
