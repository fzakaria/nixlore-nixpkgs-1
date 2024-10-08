From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: fetching the same repo from different places causes a different FOD, incompatible with other fetchers
Date: Tue, 08 Oct 2024 12:09:09 +0000
Message-ID: <347212.c2399667919@nixpkgs.nixlore.dev>
In-Reply-To: <347212@nixpkgs.nixlore.dev>
References: <347212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347212#issuecomment-2399667919
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remembered there was a PR that was the opposite of this: https://github.com/NixOS/nixpkgs/pull/153386
(it proposes to not use "source", even for `fetchFromGitHub`)
