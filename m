From: "jjanzenn" <jjanzenn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: asymptote on Darwin
Date: Sun, 12 Jan 2025 19:19:26 +0000
Message-ID: <373106.c2585885787@nixpkgs.nixlore.dev>
In-Reply-To: <373106@nixpkgs.nixlore.dev>
References: <373106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373106#issuecomment-2585885787
X-GitHub-Login: jjanzenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh, interesting. Guess Github doesn't have an obvious way to sort by parent. I'll have to get back to it later, but it does look like https://github.com/NixOS/nixpkgs/commit/ab9e5e15359c04354fab2b9acbe85dd7802f05ac is a failing child of the commit https://github.com/NixOS/nixpkgs/commit/8e4fe225931d0055550ae9e7dc3f723a784cf47e that does build. I can't see any relation between that and texlive/asymptote still but I'll have to get back to it later.
