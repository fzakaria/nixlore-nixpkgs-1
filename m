From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stirling-PDF OCR not working
Date: Tue, 14 Jan 2025 16:50:24 +0000
Message-ID: <368222.c2590534459@nixpkgs.nixlore.dev>
In-Reply-To: <368222@nixpkgs.nixlore.dev>
References: <368222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368222#issuecomment-2590534459
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using the stable nixpkgs channel with version `0.30.1` of stirling-pdf (where `/ocr-pdf` is valid). Installing it via the unstable channel (version `0.33.1`) indeed yields the error you described. Is there some way to get OCR working with future releases? I can see the bindings `BindReadOnlyPaths = [ "${pkgs.tesseract}/share/tessdata:/usr/share/tessdata" ];` within [stirling-pdf.nix](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/services/web-apps/stirling-pdf.nix), but no way to enable/use this functionality.
