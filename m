From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "xonsh: set dontWrapPythonPrograms"
Date: Thu, 04 Apr 2024 22:52:35 +0000
Message-ID: <301449.c2038405695@nixpkgs.nixlore.dev>
In-Reply-To: <301449@nixpkgs.nixlore.dev>
References: <301449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301449#issuecomment-2038405695
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sadly the unwrapped xonsh isn't available by itself so overriding...

Agreed, xonsh wrapper needs re-work. Since xonsh-unwrapped is unavailable, I can't build my own version from git in an overlay, only by editing nixpkgs.
