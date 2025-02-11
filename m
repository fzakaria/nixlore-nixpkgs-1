From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vwifi: init at 6.3-unstable-2025-02-04
Date: Tue, 11 Feb 2025 02:46:09 +0000
Message-ID: <375260.c2649690284@nixpkgs.nixlore.dev>
In-Reply-To: <375260@nixpkgs.nixlore.dev>
References: <375260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375260#issuecomment-2649690284
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, to add on: an installCheckPhase is probably a decent idea for packages in general to have. Usually it checks that something easy matches, like the version. I just iterated through all the binaries in $out and called them with --version. You're free to borrow that one :-)
