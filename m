From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: fetching dependencies via `dart pub get` results in TLS error if run in sandbox
Date: Sat, 27 Apr 2024 01:05:38 +0000
Message-ID: <307017.c2080284506@nixpkgs.nixlore.dev>
In-Reply-To: <307017@nixpkgs.nixlore.dev>
References: <307017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307017#issuecomment-2080284506
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's exactly the hints I was looking for, thanks a lot!
I'll check that out soon.
Would PRs adding new `targetPlatform`s be appreciated (if there is a good way and I can find it) then?
