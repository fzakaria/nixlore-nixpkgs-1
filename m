From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel-agent: init at 0.7.4; beszel: 0.6.2 -> 0.7.4
Date: Sun, 10 Nov 2024 13:32:01 +0000
Message-ID: <354978.c2466737839@nixpkgs.nixlore.dev>
In-Reply-To: <354978@nixpkgs.nixlore.dev>
References: <354978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354978#issuecomment-2466737839
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@giorgiga 
1. I suggest you to modify based on my code. 
2. Actually only subPackages should be modified. We can define generic.nix in beszel.passthru and call it in beszel-agent.
