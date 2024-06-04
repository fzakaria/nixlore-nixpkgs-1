From: "hzfsls" <hzfsls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Groovy scripts failed to execute after switched to unstable channel.
Date: Tue, 04 Jun 2024 11:38:05 +0000
Message-ID: <312679.c2147313369@nixpkgs.nixlore.dev>
In-Reply-To: <312679@nixpkgs.nixlore.dev>
References: <312679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312679#issuecomment-2147313369
X-GitHub-Login: hzfsls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[#315856](https://github.com/NixOS/nixpkgs/pull/315856) Should solve the problem in unstable channel.
In nixos-24.05, use `(pkgs.groovy.override { jdk = pkgs.jdk19; })` instead.
