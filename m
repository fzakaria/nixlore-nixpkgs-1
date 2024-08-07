From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Wed, 07 Aug 2024 16:57:07 +0000
Message-ID: <332957.c2273911630@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2273911630
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am somewhat inept in navigating Hydra. Could someone help me confirm whether `teleport_15` is actually broken because of the Rust bump?

Hydra hasn't built it with 1.80 yet.  If you try building it yourself on staging-next you should see that it's broken.
