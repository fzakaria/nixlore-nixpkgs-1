From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: always add efi entry if possible
Date: Wed, 21 May 2025 12:46:13 +0000
Message-ID: <408763.c2897842409@nixpkgs.nixlore.dev>
In-Reply-To: <408763@nixpkgs.nixlore.dev>
References: <408763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408763#issuecomment-2897842409
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No idea, does this happen without #408387 ?

I didn't test without secureboot, but most likely yes that PR is not causing this

Secureboot PR just signs the bootloader
