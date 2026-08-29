From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-image: use lsblk -npo PARTN to identify partition for sd-card expansion
Date: Sat, 29 Aug 2026 17:50:47 +0000
Message-ID: <390183.c5463941581@nixpkgs.nixlore.dev>
In-Reply-To: <390183@nixpkgs.nixlore.dev>
References: <390183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390183#issuecomment-5463941581
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting per multiple reports in https://github.com/NixOS/nixpkgs/issues/554294 .
