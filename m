From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't login as Admin to MediaWiki
Date: Thu, 22 Feb 2024 22:57:20 +0000
Message-ID: <290618.c1960473078@nixpkgs.nixlore.dev>
In-Reply-To: <290618@nixpkgs.nixlore.dev>
References: <290618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290618#issuecomment-1960473078
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thank you for the quick reply. I'm not using a pre-existing database, but I did have troubles with the password initially. If using an initial password of 1 character length, then MediaWiki seems to be completely broken. So I put the Nix configuration that matches the Nix module test (as shown in OP). Also, I have attempted to delete the entire database and rebuild/reinstall several times (`sudo rm -rf /var/lib/mysql`). Still I can't login.
