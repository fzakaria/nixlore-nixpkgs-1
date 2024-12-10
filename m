From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] malcontent: 0.12.0 -> 0.13.0
Date: Tue, 10 Dec 2024 05:41:35 +0000
Message-ID: <361210.r2491047193@nixpkgs.nixlore.dev>
In-Reply-To: <361210@nixpkgs.nixlore.dev>
References: <361210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361210#pullrequestreview-2491047193
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Upstream changes](https://gitlab.freedesktop.org/pwithnall/malcontent/-/compare/0.12.0...0.13.0) look okay.

I get “Failed to load user data from the system Please make sure that the AccountsService is installed and enabled.” in `malcontent-control` (`malcontent-ui` package) but it is the same in 0.12.0. Possibly because `malcontent-client` says “Error getting app filter for user 1000: App filtering is globally disabled”

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
