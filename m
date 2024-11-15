From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spread: remove platforms.linux limitation
Date: Fri, 15 Nov 2024 17:53:38 +0000
Message-ID: <356207.c2479603831@nixpkgs.nixlore.dev>
In-Reply-To: <356207@nixpkgs.nixlore.dev>
References: <356207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356207#issuecomment-2479603831
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please explicitly set `platforms = lib.platforms.unix;` or `platforms = lib.platforms.all;` as appropriate.
