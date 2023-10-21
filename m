From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox browserpass broken in unstable
Date: Sat, 21 Oct 2023 19:54:32 +0000
Message-ID: <262600.c1773908064@nixpkgs.nixlore.dev>
In-Reply-To: <262600@nixpkgs.nixlore.dev>
References: <262600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262600#issuecomment-1773908064
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to also remove `pkgs.firefox` from your `environment.systemPackages` in that case, and let the module add the overridden package.
