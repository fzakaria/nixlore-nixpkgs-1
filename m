From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport_15: 15.4.21 -> 15.4.22, teleport_16: 16.4.6 -> 16.4.8, teleport_17: init at 17.0.1
Date: Mon, 16 Dec 2024 08:21:03 +0000
Message-ID: <358048.c2544891981@nixpkgs.nixlore.dev>
In-Reply-To: <358048@nixpkgs.nixlore.dev>
References: <358048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358048#issuecomment-2544891981
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@techknowlogick seems this PR is kind of ready but just need minor change for the merge conflict. could you rebase it? 

Edit: I’d also suggest splitting this PR into multiple smaller PRs—one for the 15/16 changes and another for the 17 initialization maybe. so we can easily backport the 15/16 changes to 24.11.
