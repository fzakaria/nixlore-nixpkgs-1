From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse_m908: init at 3.4
Date: Wed, 10 Jul 2024 13:52:52 +0000
Message-ID: <326060.rc1672311166@nixpkgs.nixlore.dev>
In-Reply-To: <326060@nixpkgs.nixlore.dev>
References: <326060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326060#discussion_r1672311166
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mouse_m908/default.nix b/pkgs/os-specific/linux/mouse_m908/default.nix

Please move this to `pkgs/by-name`, if it doesn't depend on linux-headers, is a kernel module of something
