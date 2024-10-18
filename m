From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Fri, 18 Oct 2024 07:33:55 +0000
Message-ID: <348193.c2421656161@nixpkgs.nixlore.dev>
In-Reply-To: <348193@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#issuecomment-2421656161
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @sodiboo. Could you include a `disabledModules` in your flake to disable the nixpkgs niri module (see https://nixos.org/manual/nixos/stable/#sec-replace-modules for documentation), so that we can merge this PR when it's ready without impacting users of your flake?

You are then free to either keep on maintaining your flake, or deprecate it and redirect people to the new module introduced here.
