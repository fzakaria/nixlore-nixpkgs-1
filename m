From: "YaroKasear" <YaroKasear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FZF missing /share/fzf.
Date: Thu, 11 Apr 2024 16:11:01 +0000
Message-ID: <303381.c2050045555@nixpkgs.nixlore.dev>
In-Reply-To: <303381@nixpkgs.nixlore.dev>
References: <303381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303381#issuecomment-2050045555
X-GitHub-Login: YaroKasear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try adding to `environment.pathsToLink = "/share/fzf";` in your configuration.nix?

Wouldn't this just create /share/fzf on /? I'm not sure what this will help.
