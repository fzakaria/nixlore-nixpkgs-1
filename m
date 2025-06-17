From: "someone-stole-my-name" <someone-stole-my-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.copilot: Switch to copilot-language-server to copilot-language-server-fhs
Date: Tue, 17 Jun 2025 08:02:36 +0000
Message-ID: <405663.c2979345252@nixpkgs.nixlore.dev>
In-Reply-To: <405663@nixpkgs.nixlore.dev>
References: <405663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405663#issuecomment-2979345252
X-GitHub-Login: someone-stole-my-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke copilot on Darwin as FHS is not working while the non FHS one works just fine. Reverting this commit fixed the issue on my end.
