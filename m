From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sunshine
Date: Thu, 11 Jul 2024 12:22:03 +0000
Message-ID: <326299.c2222793481@nixpkgs.nixlore.dev>
In-Reply-To: <326299@nixpkgs.nixlore.dev>
References: <326299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326299#issuecomment-2222793481
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#326057 should solve it for 0.23.1 -- upstream has already fixed compatibility with new miniupnpc in https://github.com/LizardByte/Sunshine/pull/2782 as well, but the patch is not directly compatible with 0.23.1 -- next release should be able to work with new and old miniupnpc.
