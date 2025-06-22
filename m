From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_ham: init
Date: Sun, 22 Jun 2025 11:28:19 +0000
Message-ID: <389291.c2994135938@nixpkgs.nixlore.dev>
In-Reply-To: <389291@nixpkgs.nixlore.dev>
References: <389291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389291#issuecomment-2994135938
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I think it's reasonable to expect people to ping the maintainers of an ecosystem when making changes to it, especially when it comes to "mission-critical" components such as stdenv or the kernel.

Especially when it's building on top of those things in a way that introduces maintenance overhead for the underlying things. This is currently blocking removal of 6.13, for example, which is how I even found out about it.  Committers need to consider the impacts of the changes they merge on existing maintenance processes.
