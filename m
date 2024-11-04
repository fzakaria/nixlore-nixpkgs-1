From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Mon, 04 Nov 2024 00:00:59 +0000
Message-ID: <326102.r2411975648@nixpkgs.nixlore.dev>
In-Reply-To: <326102@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#pullrequestreview-2411975648
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like a great start to me.

I do have a few nitpicks and one potentially-blocking comment.

A from-source build would be preferable (and [is possible and trivial through `maven.buildMavenPackage`](https://nixos.org/manual/nixpkgs/unstable/#maven-buildmavenpackage)), but is not pressing.
