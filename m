From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Thu, 27 Mar 2025 22:31:14 +0000
Message-ID: <393113.c2759677794@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-2759677794
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for giving it a spin, @Herschenglime, could you try and start Rack with a different user directory, e.g. `Rack -u /tmp/vcv-test` (see ["Command line usage" from the VCV Manual](https://vcvrack.com/manual/Installing#Command-line-usage))

Please replace `Rack` with whatever the executable is called on linux.
