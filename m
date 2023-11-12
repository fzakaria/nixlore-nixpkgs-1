From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: npm Prefetcher hangs with old lockfiles
Date: Sun, 12 Nov 2023 21:56:14 +0000
Message-ID: <266825.c1807251951@nixpkgs.nixlore.dev>
In-Reply-To: <266825@nixpkgs.nixlore.dev>
References: <266825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266825#issuecomment-1807251951
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify a bit, this isn't something specific to older lockfiles, it just looks like there is a version spec format that our fetcher does not currently support, but probably should
