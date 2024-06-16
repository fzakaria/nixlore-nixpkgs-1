From: "florian-sanders-cc" <florian-sanders-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clever-tools: init at 3.7.0
Date: Sun, 16 Jun 2024 09:06:05 +0000
Message-ID: <319818.rc1641745462@nixpkgs.nixlore.dev>
In-Reply-To: <319818.rc1641594299@nixpkgs.nixlore.dev>
References: <319818@nixpkgs.nixlore.dev> <319818.rc1641594299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319818#discussion_r1641745462
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix

They are used to install the completions during the `postInstall` hook but I forgot about them.
I'll remove them at the end of the `postInstall` hook, let me know if you think there's a better solution, thanks!
