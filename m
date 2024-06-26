From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.7
Date: Wed, 26 Jun 2024 03:49:44 +0000
Message-ID: <311178.c2190501918@nixpkgs.nixlore.dev>
In-Reply-To: <311178@nixpkgs.nixlore.dev>
References: <311178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311178#issuecomment-2190501918
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fear this won't suffice. When using the code from this page we run into a problem when doing `cppman -m true`. It tries to install the manpages globally by changing the `.manpath` file, but this file is typically managed externally through home manager. Can there be anything done about that?

Thanks for reminding me, i will try in the weekend to address the issues and finish the pr.

Usually a patch is created removing any functionality that modifys the filesystem that is managed by nix.
