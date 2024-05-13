From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Symfony CLI version command shows current time as build date
Date: Mon, 13 May 2024 10:43:17 +0000
Message-ID: <311315.c2107241608@nixpkgs.nixlore.dev>
In-Reply-To: <311315@nixpkgs.nixlore.dev>
References: <311315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311315#issuecomment-2107241608
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Is this really a problem?

If you really want to fix it, it is possible to add: `"-X main.buildDate=<something>"` in [here](https://github.com/NixOS/nixpkgs/blob/aac3aeaf2ff230af121534e26262feb6428214ff/pkgs/by-name/sy/symfony-cli/package.nix#L23) with a fixed date value or possibly the date of the commit tag.
