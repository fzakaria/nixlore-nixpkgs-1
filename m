From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Thu, 14 Nov 2024 00:54:58 +0000
Message-ID: <310484.c2475127804@nixpkgs.nixlore.dev>
In-Reply-To: <310484@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#issuecomment-2475127804
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note that to run the tests I added you can run the following from nixpkgs root folder: `nix-build . -A nixosTests.password-option-override-ordering` and `nix-build . -A nixosTests.systemd-sysusers-password-option-override-ordering`. 

Looks like the latter is failing now due to a new assertion about user types, so I will have to investigate.
