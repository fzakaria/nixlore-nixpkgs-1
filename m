From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_{hpn,gssapi}: add backported security fix patches
Date: Tue, 02 Jul 2024 11:54:50 +0000
Message-ID: <323768.c2202970503@nixpkgs.nixlore.dev>
In-Reply-To: <323768@nixpkgs.nixlore.dev>
References: <323768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323768#issuecomment-2202970503
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are not applied to 9.8p1.  This PR backports them for non-upstream variants of OpenSSH that have not yet caught up with 9.8p1.
