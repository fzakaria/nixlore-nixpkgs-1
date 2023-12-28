From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpa2nix: update to work with Emacs HEAD
Date: Thu, 28 Dec 2023 13:11:56 +0000
Message-ID: <276943.c1871165714@nixpkgs.nixlore.dev>
In-Reply-To: <276943@nixpkgs.nixlore.dev>
References: <276943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276943#issuecomment-1871165714
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

22k rebuilds across four platforms onto master is not really okay. Even if the builds are small, they clog hydra for a long time, disrupting its capability to deliver timely build results to end users.

The rebuild flags really do reflect a traffic signal, and red means you have to stop.
