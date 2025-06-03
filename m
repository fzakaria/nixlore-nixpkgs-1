From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_curl-impersonate_0.8.0_=E2=86=92_0.8.2?=
Date: Tue, 03 Jun 2025 03:38:40 +0000
Message-ID: <369972.c2933285641@nixpkgs.nixlore.dev>
In-Reply-To: <369972@nixpkgs.nixlore.dev>
References: <369972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369972#issuecomment-2933285641
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't want to open a Nixpkgs PR?

it's not that I don't want to open a nixpkgs PR, but I'm trying to fix the `postFixup` step and checking if there are any python curl-cffi issues. I'd also rather not have to maintain our own version of upstream's patchset.

In the meantime I'm honestly considering if it isn't easier to just use upstream's binary release with `autoPatchelf` or something.

I've also been extremely burnt out and very sick so things have been going pretty slow. If anyone wants to take it over feel free to do it, but in the meantime I'm gonna do what I can at my own pace.
