From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: include pre-defined spam-filter
Date: Sun, 23 Jun 2024 09:38:58 +0000
Message-ID: <321828.c2184920684@nixpkgs.nixlore.dev>
In-Reply-To: <321828@nixpkgs.nixlore.dev>
References: <321828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321828#issuecomment-2184920684
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OfBorgs status check of the passthru tests show that it's failing (not sure why as the spam-filter should be disabled by default atm), but I wanted to check that and it was to late for me yesterday to dig into nixos test execution :) I'll try to take a look today.

Try to rebase this PR on nixpkgs/master to include the patch added in PR #321806. This should solve the issue with the NixOS test.
