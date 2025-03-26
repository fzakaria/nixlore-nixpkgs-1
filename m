From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: switch from using umask to install -m
Date: Wed, 26 Mar 2025 20:44:36 +0000
Message-ID: <393418.c2755706660@nixpkgs.nixlore.dev>
In-Reply-To: <393418@nixpkgs.nixlore.dev>
References: <393418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393418#issuecomment-2755706660
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems initially `install -m` was mistakenly proposed as a solution, but it does not prevent the leak: https://github.com/NixOS/nixpkgs/issues/121293#issuecomment-831153438
