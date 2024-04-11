From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FZF missing /share/fzf.
Date: Thu, 11 Apr 2024 16:07:39 +0000
Message-ID: <303381.c2050039880@nixpkgs.nixlore.dev>
In-Reply-To: <303381@nixpkgs.nixlore.dev>
References: <303381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303381#issuecomment-2050039880
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try adding to `environment.pathsToLink = "/share/fzf";` in your configuration.nix?
