From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: raopOpenFirewall option
Date: Thu, 21 Mar 2024 14:57:43 +0000
Message-ID: <297479.c2012527878@nixpkgs.nixlore.dev>
In-Reply-To: <297479@nixpkgs.nixlore.dev>
References: <297479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297479#issuecomment-2012527878
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this really need to be in the Pipewire module?

Well, each http server packaging also handles opening their ports, why shouldn't pipewire?

> I feel like there might be other implementations of AirPlay that will also want it?

The same module is available in pulseaudio
