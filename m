From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's out-of-memory killer (`oomd`) is turned on, despite kernel OoM killer (`mglru`) also being enabled on kernels past 6.2 (NixOS 24.05+)
Date: Thu, 29 Aug 2024 14:27:39 +0000
Message-ID: <338175.c2317874232@nixpkgs.nixlore.dev>
In-Reply-To: <338175@nixpkgs.nixlore.dev>
References: <338175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338175#issuecomment-2317874232
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Killing process groups is generally _good_, and `min_ttl_ms` will not kick in until you're already _very_ close to out of memory, no matter how high you set that value.
