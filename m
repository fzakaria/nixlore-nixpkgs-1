From: "igo95862" <igo95862@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Thu, 16 Jan 2025 14:25:29 +0000
Message-ID: <373790.c2595869891@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2595869891
X-GitHub-Login: igo95862
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend using `mkDerivation` and removing the `-I` from shebang options.
