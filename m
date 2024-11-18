From: "jsimonetti" <jsimonetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Mon, 18 Nov 2024 20:05:51 +0000
Message-ID: <356803.c2484004703@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2484004703
X-GitHub-Login: jsimonetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `sandbox = relaxed` to `/etc/nix/nix.conf` also fixes the build.
