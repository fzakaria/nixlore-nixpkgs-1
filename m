From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 24.11.1 -> 25.02.1
Date: Wed, 23 Apr 2025 14:38:09 +0000
Message-ID: <398531.r2787591540@nixpkgs.nixlore.dev>
In-Reply-To: <398531@nixpkgs.nixlore.dev>
References: <398531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398531#pullrequestreview-2787591540
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @prusnak @jb55

> postInstall is not required anymore

That's apparently because clnrest is now a rust plugin (https://github.com/ElementsProject/lightning/releases/tag/v25.02).
