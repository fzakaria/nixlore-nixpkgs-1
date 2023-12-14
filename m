From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: update defaultText for services.udev.path
Date: Thu, 14 Dec 2023 15:42:21 +0000
Message-ID: <274236.c1856083215@nixpkgs.nixlore.dev>
In-Reply-To: <274236@nixpkgs.nixlore.dev>
References: <274236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274236#issuecomment-1856083215
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think usually for these cases we write something in the description like "this and that value are automatically included". 
I think adding this in `defaultText` gives the impression that this value is assigned with `mkOptionDefault` priority and will get overridden when assigned to, even though that's not the case.
