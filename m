From: "uPaymeiFixit" <uPaymeiFixit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_20 fails to install some native npm packages on darwin
Date: Thu, 11 Jul 2024 22:52:50 +0000
Message-ID: <326173.c2224083458@nixpkgs.nixlore.dev>
In-Reply-To: <326173@nixpkgs.nixlore.dev>
References: <326173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326173#issuecomment-2224083458
X-GitHub-Login: uPaymeiFixit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting. I have a friend who is also able to reproduce it. 
Can you try running `node -p require("node-rdkafka")` within the nix shell?
I was able to get node-rdkafka installed by installing gcc and llvm via nix, but when I required it I ran into [other issues](https://github.com/Blizzard/node-rdkafka/issues/1084).
