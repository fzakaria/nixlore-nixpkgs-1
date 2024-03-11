From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waydroid UI causes service to not listen
Date: Mon, 11 Mar 2024 11:25:22 +0000
Message-ID: <294949.c1988219933@nixpkgs.nixlore.dev>
In-Reply-To: <294949@nixpkgs.nixlore.dev>
References: <294949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294949#issuecomment-1988219933
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you enable the waydroid service in your `configuration.nix` with `virtualisation.waydroid.enable = true;`?
