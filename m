From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: init at 0.6.2
Date: Sun, 10 Nov 2024 01:46:33 +0000
Message-ID: <345444.c2466542435@nixpkgs.nixlore.dev>
In-Reply-To: <345444@nixpkgs.nixlore.dev>
References: <345444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345444#issuecomment-2466542435
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Bot-wxt1221 I started the same work (I didn't notice it was already in progress). Wanna collaborate?

At the moment I have the packages for `beszel` and `beszel-agent` (for 0.7.4 but only tested on linux), I am almost done with a module for the agent and will (soon™) start on a module for the hub (the beszel dev is really helping a lot - see https://github.com/henrygd/beszel/issues/275)

I see your package has a patch for `package-lock.json`, is that still relevant for 0.7.4?
