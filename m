From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cura
Date: Wed, 10 Jul 2024 12:50:02 +0000
Message-ID: <325896.c2220430973@nixpkgs.nixlore.dev>
In-Reply-To: <325896@nixpkgs.nixlore.dev>
References: <325896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325896#issuecomment-2220430973
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some related discussion is in #186570 Sip4 has explicitly disabled python 3.12, as it needs distutils which were removed in that version: [544c197](https://github.com/NixOS/nixpkgs/commit/544c197eb80505155ceea67aac87af9f217f7310)
> 
> Both cura and sip4 are really old currently.

I would suggest replacing the current cura package with a simple wrap off its appImage similar to https://github.com/NixOS/nixpkgs/issues/186570#issuecomment-1627797219 until someone figures out the conan build to build from source?
