From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: fix darwin permissions
Date: Thu, 26 Dec 2024 05:54:22 +0000
Message-ID: <367974.c2562186709@nixpkgs.nixlore.dev>
In-Reply-To: <367974@nixpkgs.nixlore.dev>
References: <367974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367974#issuecomment-2562186709
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin review just hanging on `python3.12-flask-session-0.8.0 (pytestRemoveBytecodePhase)`

Looks like that's also the behavior current on Hydra https://hydra.nixos.org/build/282823764
