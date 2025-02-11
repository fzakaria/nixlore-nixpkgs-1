From: "cebtenzzre" <cebtenzzre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpt4all: drop unnecessary dependencies
Date: Tue, 11 Feb 2025 22:58:28 +0000
Message-ID: <381298.r2610300931@nixpkgs.nixlore.dev>
In-Reply-To: <381298@nixpkgs.nixlore.dev>
References: <381298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381298#pullrequestreview-2610300931
X-GitHub-Login: cebtenzzre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can also remove qt6.qtquicktimeline, that was never actually used.

And I think an explicit dependency on qt6.qtbase and qt6.qtdeclarative would be a good idea. Those are both definitely needed.
