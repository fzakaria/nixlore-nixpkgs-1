From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_20
Date: Fri, 19 Jul 2024 03:09:14 +0000
Message-ID: <326150.c2237993545@nixpkgs.nixlore.dev>
In-Reply-To: <326150@nixpkgs.nixlore.dev>
References: <326150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326150#issuecomment-2237993545
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Once the \_\_ENVIRONMENT_MAC_OS_X_VERSION_MIN_REQUIRED__ warnings start showing, it starts looping and the process never exits.

Looking at the logs you’ve provided (https://gist.githubusercontent.com/agj/7282fda50c4d94751be7b47fd2bf7a9c/raw/590bc3f473eacc586639b1b526d472bdd99cb01b/build-nodejs-20-nix-error.log), I don’t see any particular spot where it starts looping (but it does print the warning for many different files being compiled) until an ongoing build is manually interrupted 🧐
