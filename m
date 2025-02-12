From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: add support for --private-users
Date: Wed, 12 Feb 2025 12:19:10 +0000
Message-ID: <362210.c2653552896@nixpkgs.nixlore.dev>
In-Reply-To: <362210@nixpkgs.nixlore.dev>
References: <362210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362210#issuecomment-2653552896
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felbinger Thanks for the reproducer. I tried various additional capabilities but could not find a way to get both `--network-namespace-path` and `--private-users` to work. Opened an issue upstream: https://github.com/systemd/systemd/issues/36363
