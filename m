From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow specifying specialArgs from nixos-rebuild?
Date: Mon, 01 Jul 2024 05:26:18 +0000
Message-ID: <323717.c2199265135@nixpkgs.nixlore.dev>
In-Reply-To: <323717@nixpkgs.nixlore.dev>
References: <323717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323717#issuecomment-2199265135
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using reproducibility here to mean the same config should result in the same build output. You can't get the same output if you're passing getting config from the environment or CLI flags. Channels are bad enough in this respect, as everyone will have different channels; let's not make the situation actively worse.

Also you still haven't explained what your use case is yet.
