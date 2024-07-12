From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Fri, 12 Jul 2024 21:54:23 +0000
Message-ID: <326102.c2226403780@nixpkgs.nixlore.dev>
In-Reply-To: <326102@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#issuecomment-2226403780
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> good point, it's way better for maintaining. it just kinda bugs me that there's some files that are unnescessary. let's see if other reviewers think it's fine?

OK, let‘s see. If we finally do poke around with the readme and the tutorial files, perhaps instead of deleting it is better moving them to $HOME/.filius/ so that users can read them?
