From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Mon, 03 Feb 2025 21:52:44 +0000
Message-ID: <302688.c2632163209@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-2632163209
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, `programs.ssh.package = pkgs.opensshWithKerberos;` does not work for me, because this does not propagate to the hundreds of packages that have `openssh` as a dependency. The only way to do this is a mass-rebuild.

Can you show an example in nixpkgs where there is a dependency on pkgs.openssh? Can they be migrated to use programs.ssh.package instead?
