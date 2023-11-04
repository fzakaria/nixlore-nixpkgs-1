From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JACK applications can no longer connect to pipewire with JACK support
Date: Sat, 04 Nov 2023 11:28:16 +0000
Message-ID: <265128.c1793417796@nixpkgs.nixlore.dev>
In-Reply-To: <265128@nixpkgs.nixlore.dev>
References: <265128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265128#issuecomment-1793417796
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream recommended way is to use the `pw-jack` wrapper, which sets `LD_PRELOAD` for a specific application.
