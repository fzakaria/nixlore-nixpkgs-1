From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomodoro-gtk: init at 1.4.1
Date: Fri, 12 Apr 2024 03:13:22 +0000
Message-ID: <302852.c2050889150@nixpkgs.nixlore.dev>
In-Reply-To: <302852@nixpkgs.nixlore.dev>
References: <302852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302852#issuecomment-2050889150
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin build is stuck for two days. It should skip the same way as x86_64-darwin:

https://github.com/NixOS/nixpkgs/blob/1042fd8b148a9105f3c0aca3a6177fd1d9360ba5/pkgs/development/interpreters/spidermonkey/common.nix#L195
