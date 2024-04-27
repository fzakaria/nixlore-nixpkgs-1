From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `buildkite-agent` doesn't support plugins
Date: Sat, 27 Apr 2024 09:35:29 +0000
Message-ID: <305065.c2080431877@nixpkgs.nixlore.dev>
In-Reply-To: <305065@nixpkgs.nixlore.dev>
References: <305065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305065#issuecomment-2080431877
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are managing hooks and plugins outside of nix, you might consider contributing support for them in the nixos module! Currently hooks are a configurable option but I'm not sure of plugins.
