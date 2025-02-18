From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvi
Date: Tue, 18 Feb 2025 20:04:33 +0000
Message-ID: <382978.c2666821801@nixpkgs.nixlore.dev>
In-Reply-To: <382978@nixpkgs.nixlore.dev>
References: <382978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382978#issuecomment-2666821801
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, it broke after this staging-next merge: https://github.com/nixOS/nixpkgs/pull/361878

Probably the gcc13 -> gcc14 bump is the issue
