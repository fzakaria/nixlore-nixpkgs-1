From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: drop nvidia-vaapi-driver from 32bit drivers
Date: Sun, 28 Jul 2024 00:55:54 +0000
Message-ID: <330455.c2254298810@nixpkgs.nixlore.dev>
In-Reply-To: <330455@nixpkgs.nixlore.dev>
References: <330455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330455#issuecomment-2254298810
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only 32 bit applications I know which are frequently used on NixOS are wine and steam.

Those might still be using gstreamer and/or VAAPI internally.
