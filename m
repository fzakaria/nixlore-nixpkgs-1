From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland support dolphin
Date: Thu, 05 Sep 2024 15:42:16 +0000
Message-ID: <339831.c2332073477@nixpkgs.nixlore.dev>
In-Reply-To: <339831@nixpkgs.nixlore.dev>
References: <339831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339831#issuecomment-2332073477
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same problem as qtsvg - it would need to be added to _every_ package. There are other approaches, e.g. adding qtwayland back to `wrapQtAppsHook`, or splitting `wrapQtAppsHook` into headless and headed versions, but this is definitely not a solution. Please stop just sending in PRs and talk to us on Matrix if you want to understand why certain things are the way they are.
