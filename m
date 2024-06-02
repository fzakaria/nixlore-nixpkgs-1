From: "cornerman" <cornerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package jetbrains.idea-community installs wrong version
Date: Sun, 02 Jun 2024 20:28:29 +0000
Message-ID: <281648.c2144011152@nixpkgs.nixlore.dev>
In-Reply-To: <281648@nixpkgs.nixlore.dev>
References: <281648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281648#issuecomment-2144011152
X-GitHub-Login: cornerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Arguggi Just stumbled over this problem as well and a friend of mine as well. What we did now is installing the `jetbrains.idea-community-bin` package instead, which works as expected.

So, it seems to me, that something might be actually broken this time.
