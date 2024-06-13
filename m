From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Thu, 13 Jun 2024 08:08:22 +0000
Message-ID: <319053.c2164939755@nixpkgs.nixlore.dev>
In-Reply-To: <319053@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#issuecomment-2164939755
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ModuleNotFoundError: No module named 'rapidocr_onnxruntime'
> 
> @natsukium Do you have an idea on how we could fix this?

I suspect that the wheel isn't actually built correctly unless the models are bundled with it — I tried adding some of the models and the build process actually added those to the wheel, so that might be the reason why
