From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: init at 0.0.8
Date: Wed, 30 Oct 2024 03:49:22 +0000
Message-ID: <349198.c2445774853@nixpkgs.nixlore.dev>
In-Reply-To: <349198@nixpkgs.nixlore.dev>
References: <349198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349198#issuecomment-2445774853
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For testing purposes, I just installed it on my machine? Or anything else? I haven't experienced testing modules or packages in NixOS previously

Main thing to look for is trying to get the systemd service running and configuring the daemon using the module settings in `services.intel-lpmd.settings`. They currently are 1-to-1 with the xml attributes on the github repo, so you can easily configure them from there.
