From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] nixos/regreet: Unclear NixOS rebuild failure wiith `regreetd` package.
Date: Fri, 27 Sep 2024 20:16:37 +0000
Message-ID: <344915.c2379988890@nixpkgs.nixlore.dev>
In-Reply-To: <344915@nixpkgs.nixlore.dev>
References: <344915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344915#issuecomment-2379988890
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that the option set here does not exist on 24.05 yet. It's obviously going to fail if you try to set it. (Note that the module system intentionally checks for options definitions even if you "disable" them via `mkIf`.)

This looks like an error in your config to me.
