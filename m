From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.prophet: 1.1.5 -> 1.1.6, fix build
Date: Fri, 24 Jan 2025 11:14:59 +0000
Message-ID: <369207.c2612274619@nixpkgs.nixlore.dev>
In-Reply-To: <369207@nixpkgs.nixlore.dev>
References: <369207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369207#issuecomment-2612274619
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why eval was failing, `src.rev` should still be present even if only `tag` is supplied to `fetchFromGitHub`.
Though, you're right that `src.tag` should have been used for the changelog.
