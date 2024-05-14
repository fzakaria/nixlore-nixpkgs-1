From: "tomaskallup" <tomaskallup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages.typescript-language-server
Date: Tue, 14 May 2024 18:18:58 +0000
Message-ID: <311638.c2110843327@nixpkgs.nixlore.dev>
In-Reply-To: <311638@nixpkgs.nixlore.dev>
References: <311638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311638#issuecomment-2110843327
X-GitHub-Login: tomaskallup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to update, which is how I found the error and it's currently preventing me from updating.

I'll try to remove all of those packages, rebuild my system and then re-add them to see if that allows Nix to update and then successfully builds.
I hope this is not an issue with me mixing channels, if so, I might switch to unstable completely.
