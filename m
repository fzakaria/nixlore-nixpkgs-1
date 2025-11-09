From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Sun, 09 Nov 2025 14:43:15 +0000
Message-ID: <422550.c3508419640@nixpkgs.nixlore.dev>
In-Reply-To: <422550@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#issuecomment-3508419640
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I bumped the mktxp version to `1.2.15`, also added the three new mktxp module options `bandwidth_test_dns_server`, ` persistent_dhcp_cache` and `w60g` + rebased into a linear history. This means that https://github.com/NixOS/nixpkgs/pull/459703 can be closed and we can merge all of the relevant changes in this PR.

@BonusPlay Would you mind doing a review of the mktxp changes, which might help speed this up? <3

@h7x4 I super apologize for the ping, but could you please review the module changes, since we could close the https://github.com/NixOS/nixpkgs/pull/459703 PR <3 Thanks again!
