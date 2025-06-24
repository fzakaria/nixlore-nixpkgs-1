From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: pter
Date: Tue, 24 Jun 2025 12:50:36 +0000
Message-ID: <419502.c3000346543@nixpkgs.nixlore.dev>
In-Reply-To: <419502@nixpkgs.nixlore.dev>
References: <419502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419502#issuecomment-3000346543
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can override some packages with custom flags.

E.g. here, instead of changing the default `? false` value you could have written
`(pter.override { withQt = true; })` in the list of packages in `mkShell` (or any other location where you'd want to add the package)
