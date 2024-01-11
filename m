From: "christoph-cullmann" <christoph-cullmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] bcachefs in NixOS
Date: Thu, 11 Jan 2024 08:17:55 +0000
Message-ID: <269580.c1886594312@nixpkgs.nixlore.dev>
In-Reply-To: <269580@nixpkgs.nixlore.dev>
References: <269580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269580#issuecomment-1886594312
X-GitHub-Login: christoph-cullmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the current state on unstable with 6.7 and the https://wiki.nixos.org/wiki/Bcachefs#NixOS_installation_on_bcachefs guide. So far all fine, the only issues I have is that if you have x encrypted filesystems during boot it will ask x times.
