From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocenaudio fails to build on NixOS 23.11
Date: Sat, 30 Mar 2024 11:10:51 +0000
Message-ID: <297504.c2028015594@nixpkgs.nixlore.dev>
In-Reply-To: <297504@nixpkgs.nixlore.dev>
References: <297504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297504#issuecomment-2028015594
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice, then I'll close this issue when building succeeds :)

Sorry it won't let me backport the PR to 23.11, due to a change in syntax for the command `substituteInPlace`.
