From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: 2.2.3 -> 2.3.0
Date: Sat, 05 Oct 2024 19:28:20 +0000
Message-ID: <332452.c2395166327@nixpkgs.nixlore.dev>
In-Reply-To: <332452@nixpkgs.nixlore.dev>
References: <332452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332452#issuecomment-2395166327
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Rebased pcsclite against staging branch (CI checks were failing)
* Build and test pcsclite OK (tested with branch rebased against master locally, because my computer is not powerful enough to rebuild 500+ packages) on x86_64-linux and aarch64-darwin
