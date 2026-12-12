From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.grain: skip failing test
Date: Sat, 12 Dec 2026 00:18:30 +0000
Message-ID: <600757.c7639820648@nixpkgs.nixlore.dev>
In-Reply-To: <600757@nixpkgs.nixlore.dev>
References: <600757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600757#issuecomment-7639820648
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related https://github.com/NixOS/nixpkgs/issues/600372
I think we should disable all of these (since they are similar): `test_execution_summary_with_no_logging`, `test_message_is_kept`, `test_prefix_is_part_of_message`, `test_execution_summary_with_logging`
