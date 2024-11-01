From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: IPA modules do not have a valid signature
Date: Fri, 01 Nov 2024 05:42:26 +0000
Message-ID: <351842.c2451330807@nixpkgs.nixlore.dev>
In-Reply-To: <351842@nixpkgs.nixlore.dev>
References: <351842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351842#issuecomment-2451330807
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Looks like we should restore that fixup but also keep the static key because of reproducible builds. Can you make a pull request?
