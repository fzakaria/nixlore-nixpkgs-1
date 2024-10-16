From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] lutris: fix libjansson and cursor issues
Date: Wed, 16 Oct 2024 11:38:50 +0000
Message-ID: <349003.c2416557785@nixpkgs.nixlore.dev>
In-Reply-To: <349003@nixpkgs.nixlore.dev>
References: <349003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349003#issuecomment-2416557785
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a backport is acceptable here because we merely fix a minor bug that does not break any APIs; there's just more packages in an already bloated closure that people likely already had on their systems anyways.
