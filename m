From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: fetching dependencies via `dart pub get` results in TLS error if run in sandbox
Date: Tue, 30 Apr 2024 12:47:37 +0000
Message-ID: <307017.c2085240434@nixpkgs.nixlore.dev>
In-Reply-To: <307017@nixpkgs.nixlore.dev>
References: <307017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307017#issuecomment-2085240434
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll provide my progress in this PR: https://github.com/NixOS/nixpkgs/pull/307983

I havent tested anything yet, and let you know when its ready for review or when I need more help :)

---

edit: i seem to have a problem with ncurses (which does not arise when using nixpkgs 23.11), if someone could check out my PR and/or provide help, that would be greatly appreciated :)
