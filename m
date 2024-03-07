From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-03-01
Date: Thu, 07 Mar 2024 10:06:51 +0000
Message-ID: <292500.c1983170005@nixpkgs.nixlore.dev>
In-Reply-To: <292500@nixpkgs.nixlore.dev>
References: <292500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292500#issuecomment-1983170005
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that would say to install **everything** into $dev, which wouldn't be what we want.

EDIT: unfortunately, cmake is significantly more difficult around multiple-output derivations than autotools (or meson), in my experience.
