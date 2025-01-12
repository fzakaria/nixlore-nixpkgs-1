From: "jjanzenn" <jjanzenn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: asymptote on Darwin
Date: Sun, 12 Jan 2025 18:26:31 +0000
Message-ID: <373106.c2585860244@nixpkgs.nixlore.dev>
In-Reply-To: <373106@nixpkgs.nixlore.dev>
References: <373106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373106#issuecomment-2585860244
X-GitHub-Login: jjanzenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a search over the commits and found that it builds fine on https://github.com/NixOS/nixpkgs/commit/8e4fe225931d0055550ae9e7dc3f723a784cf47e but fails on b49f2301a43c9d97ce384ed220f2c9308b8d6d20 which is the commit immediately after the successful commit. I'm even more confused now because the failing commit seems to have nothing to do with aymptote or texlive.
