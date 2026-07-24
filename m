From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Fri, 24 Jul 2026 02:38:41 +0000
Message-ID: <410814.c5065606775@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-5065606775
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW linux-enable-ir-emitter uses gtk3, but I can help with the removal of gtk2 related code from `opencv4Full`.

@fufexan GTK2 is used in OpenCV 4 High level GUI functions: https://docs.opencv.org/4.13.0/db/d05/tutorial_config_reference.html#tutorial_config_reference_highgui , looking at Hydra build log https://hydra.nixos.org/build/339140586/nixlog/1 , it always prefers GTK3 for the highgui module if provided.

Opened https://github.com/NixOS/nixpkgs/pull/545459
