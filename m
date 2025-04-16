From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install the official IVPN Desktop app
Date: Wed, 16 Apr 2025 15:45:34 +0000
Message-ID: <337129.c2809997392@nixpkgs.nixlore.dev>
In-Reply-To: <337129@nixpkgs.nixlore.dev>
References: <337129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337129#issuecomment-2809997392
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ivpn-ui` is packaged now, though it isn't pulled in by `services.ivpn.enable = true;`, you'll have to add `pkgs.ivpn-ui` to your `systemPackages`
