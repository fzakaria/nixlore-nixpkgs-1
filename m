From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-wayland-extra: init at 0.7.0, python3Packages.streamcontroller-streamdeck: init at 0.1.5, Streamcontroller: 1.5.0-beta.8 -> 1.5.0-beta.12
Date: Tue, 15 Jul 2025 22:19:13 +0000
Message-ID: <416567.c3075921742@nixpkgs.nixlore.dev>
In-Reply-To: <416567@nixpkgs.nixlore.dev>
References: <416567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416567#issuecomment-3075921742
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, it looks like yesterday one of our dependency (`textual`) got marked broken in master branch (see #425335). It's not obvious to me why the package was updated and proceed to get merged into master even though it breaks many downstream packages. Anyway, perhaps we need to wait for it to be fixed or review this PR on top of older commit
