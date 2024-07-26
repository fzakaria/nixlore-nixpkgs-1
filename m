From: "coastalwhite" <coastalwhite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Fri, 26 Jul 2024 21:19:49 +0000
Message-ID: <329496.c2253522231@nixpkgs.nixlore.dev>
In-Reply-To: <329496@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#issuecomment-2253522231
X-GitHub-Login: coastalwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No if possible. We should use the xsessions and wayland sessions standard directories. That way if people add window managers or desktop environments, they should show up automatically.

There are both CLI and config options to set the paths to those.
