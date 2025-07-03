From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: add `environmentFile` option
Date: Thu, 03 Jul 2025 05:23:42 +0000
Message-ID: <415394.c3030798420@nixpkgs.nixlore.dev>
In-Reply-To: <415394@nixpkgs.nixlore.dev>
References: <415394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415394#issuecomment-3030798420
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joshprk: Personally I'm fine with using `systemd.services.oink.serviceConfig.EnvironmentFile = ...` -- no need for custom option. I'm not sure what the NixOS community in general thinks about that.
