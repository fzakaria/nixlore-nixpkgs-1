From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Wed, 28 Feb 2024 13:14:06 +0000
Message-ID: <282377.c1968959722@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1968959722
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The paths for some of the configs are wrong, `$out/wireplumber` should be `$out/share/wireplumber`, I'll fix it once I have Plasma merged.
