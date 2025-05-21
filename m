From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: always add efi entry if possible
Date: Wed, 21 May 2025 12:08:26 +0000
Message-ID: <408763.c2897716629@nixpkgs.nixlore.dev>
In-Reply-To: <408763@nixpkgs.nixlore.dev>
References: <408763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408763#issuecomment-2897716629
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS rebuild seems to run efibootmgr command to add limine on top of the EFI vars every time `nixos-rebuild boot` is used?

Any idea about this? This happens regardless of the patch of this PR
