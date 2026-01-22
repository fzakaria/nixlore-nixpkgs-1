From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gwenview does not open AVIF or JXL anymore
Date: Thu, 22 Jan 2026 16:06:00 +0000
Message-ID: <351863.c3785234132@nixpkgs.nixlore.dev>
In-Reply-To: <351863@nixpkgs.nixlore.dev>
References: <351863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351863#issuecomment-3785234132
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `qimgv` apparently needs [specific plugins not in nixpkgs](https://github.com/easymodo/qimgv?tab=readme-ov-file&rgh-link-date=2026-01-22T15%3A48%3A37.000Z#additional-image-formats) to open those formats. I'm curious why it was able to do so previously, then.

From https://github.com/novomesk/qt-jpegxl-image-plugin:

> kimageformats 5.89 contains almost identical plug-in like this one already. If you have kimg_jxl.so installed, don’t install qt-jpegxl-image-plugin. 

Seems like at least JXL _should_ work without this plugin via `kimageformats` (if correctly configured/built).
