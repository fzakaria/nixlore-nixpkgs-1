From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: VirtualBox-GuestAdditions
Date: Thu, 27 Mar 2025 18:34:48 +0000
Message-ID: <393791.c2759066814@nixpkgs.nixlore.dev>
In-Reply-To: <393791@nixpkgs.nixlore.dev>
References: <393791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393791#issuecomment-2759066814
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try/use a kernel version supported by virtualbox. Initial support for kernel 6.13 was added to virtualbox Guest Additions in 7.1.6. You seem to use kernel 6.14 that is not supported yet.
