From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: lshw fails to build when withGUI = true is set
Date: Fri, 22 Mar 2024 20:02:07 +0000
Message-ID: <298054.c2015818040@nixpkgs.nixlore.dev>
In-Reply-To: <298054@nixpkgs.nixlore.dev>
References: <298054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298054#issuecomment-2015818040
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 23.11

Ok it's fixed on unstable. So the two options are: 

1. try installing from unstable, or 
2. get the two most recent commits backported to 23.11:
https://github.com/NixOS/nixpkgs/pull/279592
https://github.com/NixOS/nixpkgs/pull/273741

P.s. might want to ping the package maintainer.
