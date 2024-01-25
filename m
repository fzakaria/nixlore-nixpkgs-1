From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restore ability to chown in fakeRootCommands for dockerTools.buildLayeredImage
Date: Thu, 25 Jan 2024 22:16:51 +0000
Message-ID: <283300.c1911088555@nixpkgs.nixlore.dev>
In-Reply-To: <283300@nixpkgs.nixlore.dev>
References: <283300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283300#issuecomment-1911088555
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I submitted a nearly identical fix in https://github.com/NixOS/nixpkgs/pull/281520. That one has a test though.

Is `fakeroot` inside `proot` better than `proot` inside `fakeroot`?
