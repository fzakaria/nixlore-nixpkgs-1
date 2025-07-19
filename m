From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: move phpPackage default into option
Date: Sat, 19 Jul 2025 16:41:25 +0000
Message-ID: <423792.c3092446197@nixpkgs.nixlore.dev>
In-Reply-To: <423792@nixpkgs.nixlore.dev>
References: <423792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423792#issuecomment-3092446197
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't get me wrong, I'm not entirely opposed to merging this, I just have a hard time understanding the final goal I'm afraid. And I do wonder if there's other things to take care of to properly fulfill this.

> I am overwriting the extensions and only using explicitly all the extensions I need

Is the idea to remove default/standard extensions that aren't needed? If so, what's the use-case behind this?

Because adding new extensions is something you can do with `phpExtraExtensions`.
