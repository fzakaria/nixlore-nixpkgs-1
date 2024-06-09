From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Sun, 09 Jun 2024 13:16:12 +0000
Message-ID: <315409.c2156603236@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2156603236
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added some more deps as third parties (all the remaining ones are heavily-rewritten forks of existing libraries or not available in nix in a version that is compatible with ossia from what I can see) ; also added support for SDL and bluetooth (for joysticks and wiimotes)
