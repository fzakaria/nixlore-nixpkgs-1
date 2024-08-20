From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Tue, 20 Aug 2024 21:20:37 +0000
Message-ID: <334269.c2299786655@nixpkgs.nixlore.dev>
In-Reply-To: <334269@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#issuecomment-2299786655
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the musl build by adding another patch by @yu-re-ka who found I screwed up the conditional compilation that was supposed to make it work >_>

I really did not get my last-minute conditional compilation additions correct this release. Should be ok now though.
