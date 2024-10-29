From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scx_layered: init at 1.0.5
Date: Tue, 29 Oct 2024 07:40:43 +0000
Message-ID: <349533.c2443468678@nixpkgs.nixlore.dev>
In-Reply-To: <349533@nixpkgs.nixlore.dev>
References: <349533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349533#issuecomment-2443468678
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as https://github.com/NixOS/nixpkgs/pull/351746 has been merged, if you want to maintain it, you can add yourself to either in the [main derivation](https://github.com/NixOS/nixpkgs/blob/355e12b665339290efd7d08180d423973d70228f/pkgs/os-specific/linux/scx/default.nix#L57) (for all subpackages). or add to [any one package's](https://github.com/NixOS/nixpkgs/blob/355e12b665339290efd7d08180d423973d70228f/pkgs/os-specific/linux/scx/scx_layered/default.nix#L28) meta.maintainer.
