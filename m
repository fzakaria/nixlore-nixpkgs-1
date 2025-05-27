From: "nicolasdumitru" <nicolasdumitru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.kernels.linux_6_14: wifi (hospot) connections fail
Date: Tue, 27 May 2025 21:13:03 +0000
Message-ID: <409858.c2914063937@nixpkgs.nixlore.dev>
In-Reply-To: <409858@nixpkgs.nixlore.dev>
References: <409858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409858#issuecomment-2914063937
X-GitHub-Login: nicolasdumitru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't made any changes to the default in my NixOS config for NetworkManager's backend so I ran a quick check with `systemctl`; it seems that the wpa_supplicant service is currently running as the Wi-Fi backend for NetworkManager at the moment. There is no iwd service on my system.
