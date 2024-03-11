From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Mon, 11 Mar 2024 09:59:51 +0000
Message-ID: <284996.c1988026904@nixpkgs.nixlore.dev>
In-Reply-To: <284996@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#issuecomment-1988026904
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've had a look and the crash looks like it's related to Mesa being too recent. After debugging it myself, I've also found [Ondsel-Development/FreeCAD#25](https://github.com/Ondsel-Development/FreeCAD/issues/25) which also hints at Mesa.

Could we use an older mesa for the package? How would that be passed to `appimageTools.wrapType2` ?
