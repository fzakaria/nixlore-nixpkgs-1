From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnuradioPackages.osmosdr: osmosdr does not integrate into gnuradio - gnuradio-companion is not aware of osmosdr
Date: Mon, 31 Mar 2025 21:22:35 +0000
Message-ID: <394970.c2767429860@nixpkgs.nixlore.dev>
In-Reply-To: <394970@nixpkgs.nixlore.dev>
References: <394970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394970#issuecomment-2767429860
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well .... the solution is described at https://nixos.wiki/wiki/GNU_Radio
Gnuradio packages must be added by overriding the `extraPackages` attribute of gnuradio.
The documentation might be a bit more explicit about that.
