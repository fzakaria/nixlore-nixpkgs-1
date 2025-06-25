From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-fiddle: 0.36.6 -> 0.36.6-unstable-2025-07-17, bump electron
Date: Wed, 25 Jun 2025 16:27:41 +0000
Message-ID: <402588.c3005404538@nixpkgs.nixlore.dev>
In-Reply-To: <402588@nixpkgs.nixlore.dev>
References: <402588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402588#issuecomment-3005404538
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk I have updated the PR to not unlock the electron version, only pin it to a non EOL version. This way we'll still need to check if using `electron_35` is fine, but it won't break unannounced later.
