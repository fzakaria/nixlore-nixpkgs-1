From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: disable update notification
Date: Mon, 02 Sep 2024 13:23:01 +0000
Message-ID: <338703.c2324753701@nixpkgs.nixlore.dev>
In-Reply-To: <338703@nixpkgs.nixlore.dev>
References: <338703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338703#issuecomment-2324753701
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just reiterating that you definitely shouldn’t be using a frozen tag rather than an active release channel (maybe the result of writing `github:NixOS/nixpkgs/24.05` rather than `github:NixOS/nixpkgs/nixos-24.05` in a flake? Kind of a footgun…).
