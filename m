From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-image: use lsblk -npo PARTN to identify partition for sd-card expansion
Date: Mon, 07 Dec 2026 11:17:58 +0000
Message-ID: <390183.c7480320239@nixpkgs.nixlore.dev>
In-Reply-To: <390183@nixpkgs.nixlore.dev>
References: <390183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390183#issuecomment-7480320239
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry this has bugged you. I honestly don't understand why you hit it on stable. Could you please check whether 

- https://github.com/NixOS/nixpkgs/pull/590509

Fixes this for you?
