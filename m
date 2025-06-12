From: "SerElliot" <SerElliot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Brother DCP-T430W Printer Driver
Date: Thu, 12 Jun 2025 04:23:12 +0000
Message-ID: <415547.c2965066223@nixpkgs.nixlore.dev>
In-Reply-To: <415547@nixpkgs.nixlore.dev>
References: <415547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415547#issuecomment-2965066223
X-GitHub-Login: SerElliot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have already tried using that driver as a template for the package I have for the newer printer [(see here)](https://gist.github.com/SerElliot/2a455bd8e4b2527faab91eb5121e50e6), but it doesn't work. Trying IPP generic printers also didn't work. I'll try to contact for support from Brother official channels to see how it should be packaged. Considering that not much has changed for this newer driver and  `brother-dcpt725dw`, I think it's just lacking some packages in `buildInputs`.
