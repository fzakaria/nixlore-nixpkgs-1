From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: notify -> notify-reload
Date: Sat, 10 May 2025 02:02:29 +0000
Message-ID: <405726.c2868219720@nixpkgs.nixlore.dev>
In-Reply-To: <405726@nixpkgs.nixlore.dev>
References: <405726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405726#issuecomment-2868219720
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also will this even hot reload without changing the nixos IfChanged?

I'm not sure, I guess not because restart is still the default change? Maybe I have to adjust some restartTriggers -> reloadTriggers, and it seems like setting ifChanged isn't recommended? I'll do that tomorrow.
