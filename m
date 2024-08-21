From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell `shellFor`: native libraries are no longer found
Date: Wed, 21 Aug 2024 10:10:51 +0000
Message-ID: <335387.c2301674788@nixpkgs.nixlore.dev>
In-Reply-To: <335387@nixpkgs.nixlore.dev>
References: <335387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335387#issuecomment-2301674788
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s an explanation, thank you! Now the question: What is the correct way to get gcc into scope? I guess the most pragmatic way is to just add it as a dependency of runCommand, but it feels like that is a bit wrong.
