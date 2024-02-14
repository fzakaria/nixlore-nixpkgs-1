From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/armagetronad: Add module with NixOS tests
Date: Wed, 14 Feb 2024 19:42:29 +0000
Message-ID: <263765.c1944478527@nixpkgs.nixlore.dev>
In-Reply-To: <263765@nixpkgs.nixlore.dev>
References: <263765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263765#issuecomment-1944478527
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I tried using systemd unit templates, but it doesn't look like they work with per-unit ExecStart being different due to potentially different packages per server. So we're stuck with `armagetronad-` vs `armagetronad@`.

On a related note, I pulled the naming scheme from [nebula](https://search.nixos.org/options?channel=23.11&show=services.nebula.networks&from=0&size=50&sort=relevance&type=packages&query=nebula) which uses `nebula@network-name`. Is this incorrect?
