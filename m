From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revpfw3: 0.4.2 -> 0.4.3
Date: Tue, 29 Oct 2024 21:19:14 +0000
Message-ID: <352126.c2445350558@nixpkgs.nixlore.dev>
In-Reply-To: <352126@nixpkgs.nixlore.dev>
References: <352126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352126#issuecomment-2445350558
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uh yeah what? Since when does ofborg do downgrades? Is something set up wrong?

r-ryantm has no notion of version number comparison, it simply compares the current version in nixpkgs and the latest upstream version. Sometimes it picks the wrong latest upstream version and this happens.
