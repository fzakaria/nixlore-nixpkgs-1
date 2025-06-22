From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_ham: init
Date: Sun, 22 Jun 2025 11:06:04 +0000
Message-ID: <389291.c2994125414@nixpkgs.nixlore.dev>
In-Reply-To: <389291@nixpkgs.nixlore.dev>
References: <389291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389291#issuecomment-2994125414
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais the intent is to test AX25 via the nixosTests, tracking latest is always fine I think, I was just copying the pattern I saw for other kernels, which was to track stable, which obviously creates the issue of having to update the attribute, which is bad. The use-case is obscure enough, I think It should always track latest. Though that would break for anyone trying to use AX25 with ZFS, but what are the chances of that? :)
