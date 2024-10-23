From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synology Drive Client on Apple Silicon doesn't start
Date: Wed, 23 Oct 2024 20:07:00 +0000
Message-ID: <342994.c2433336044@nixpkgs.nixlore.dev>
In-Reply-To: <342994@nixpkgs.nixlore.dev>
References: <342994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342994#issuecomment-2433336044
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't own an apple device to replicate this, sorry. 
Under Linux you can try removing the `~/.SynologyDrive` directory. This should be similar for MacOS probably.

Maybe @jcouyang can help, as they added the darwin support initially?
