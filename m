From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_25: init at 25.0.3
Date: Sun, 14 Jan 2024 03:02:48 +0000
Message-ID: <278607.c1890831359@nixpkgs.nixlore.dev>
In-Reply-To: <278607@nixpkgs.nixlore.dev>
References: <278607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278607#issuecomment-1890831359
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cross posting [#278531 (comment)](https://github.com/NixOS/nixpkgs/pull/278531#discussion_r1451611629) because of the change to `LimitNOFILE = 1048576;` made in [b854c8a](https://github.com/NixOS/nixpkgs/commit/b854c8aef57c870dae54f649acbd90e7d0de22f8).

The reasoning in https://github.com/moby/moby/pull/45534#issue-1708467087 sounds good to me in favor of using systemd's defaults. Removing the explicit setting of `LimitNOFILE` in this module.
