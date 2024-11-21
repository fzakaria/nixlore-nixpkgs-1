From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't mark tk as broken on Darwin
Date: Thu, 21 Nov 2024 17:51:33 +0000
Message-ID: <357222.c2491898327@nixpkgs.nixlore.dev>
In-Reply-To: <357222@nixpkgs.nixlore.dev>
References: <357222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357222#issuecomment-2491898327
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’ve fixed this for 24.11. The macOS 11 SDK bump is in `staging` for 25.05, so probably this PR will Just Work in a few weeks if merged as‐is.
