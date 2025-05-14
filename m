From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Wed, 14 May 2025 05:31:50 +0000
Message-ID: <401159.c2878726447@nixpkgs.nixlore.dev>
In-Reply-To: <401159@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#issuecomment-2878726447
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I prefer the core packages list to be just the 4 packages that when removed will crash the session, but I am fine with having all of the above too

That would be the wrong approach to be honest. We are not shipping a minimal window manager. We are shipping a desktop environment which is supposed to provide a more "full-er" experience.
