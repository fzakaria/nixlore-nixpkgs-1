From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [23.11] python311Packages.jupyterlab: 4.0.6 -> 4.0.11; jupyter-core: 5.5.0 -> 5.5.1; jupyter-server: 2.12.1 -> 2.12.4
Date: Sun, 04 Feb 2024 11:17:51 +0000
Message-ID: <285795.c1925706877@nixpkgs.nixlore.dev>
In-Reply-To: <285795@nixpkgs.nixlore.dev>
References: <285795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285795#issuecomment-1925706877
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking at the jupyter-core going from 5.5.0 -> 5.7.1 and think it might be quite a surprise for users of the stable branch, particularly if there's no _actual_ reason for it to be bumped.
