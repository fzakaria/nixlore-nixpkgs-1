From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frr: staticd does not accept -f anymore in frr-9
Date: Thu, 14 Dec 2023 21:25:34 +0000
Message-ID: <274286.c1856639798@nixpkgs.nixlore.dev>
In-Reply-To: <274286@nixpkgs.nixlore.dev>
References: <274286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274286#issuecomment-1856639798
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, all daemons have `${service}d.conf` as default config file, I'll try to adapt the nixos service accordingly to get rid of `-f` in all service definitions.
