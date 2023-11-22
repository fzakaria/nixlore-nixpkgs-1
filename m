From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akira-unstable: unbreak by removing vala-lint dependency
Date: Wed, 22 Nov 2023 23:11:06 +0000
Message-ID: <269200.c1823613827@nixpkgs.nixlore.dev>
In-Reply-To: <269200@nixpkgs.nixlore.dev>
References: <269200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269200#issuecomment-1823613827
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The glib commit I [bisected to](https://github.com/vala-lang/vala-lint/issues/181#issuecomment-1823098603) is in https://github.com/NixOS/nixpkgs/commit/bce876b8cd2e4bba28af72bd9ce2de62ef284c2b (which is still part of GNOME 45 PR).
