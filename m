From: "Linschlager" <Linschlager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2023.3.1 -> 2023.3.2
Date: Tue, 02 Jan 2024 20:24:04 +0000
Message-ID: <277573.c1874508003@nixpkgs.nixlore.dev>
In-Reply-To: <277573@nixpkgs.nixlore.dev>
References: <277573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277573#issuecomment-1874508003
X-GitHub-Login: Linschlager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like #273957 this only updates the binaries. Source builds are marked as 2023.3.2, but are actually still 2023.2.2. See #275418 and [this readme](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/jetbrains/readme.md?rgh-link-date=2023-12-30T13%3A47%3A46Z).

While that is correct - this PR updates all the binary tools, which are most of them. The additional topic of source builds is already covered in the PR you linked: https://github.com/NixOS/nixpkgs/pull/275418, so I don't see a reason to duplicate this work now.
