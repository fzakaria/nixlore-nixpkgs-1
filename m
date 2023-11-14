From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FLDIGI 4.2.00 not starting under normal user on nixos unstable
Date: Tue, 14 Nov 2023 01:11:18 +0000
Message-ID: <266823.c1809383099@nixpkgs.nixlore.dev>
In-Reply-To: <266823@nixpkgs.nixlore.dev>
References: <266823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266823#issuecomment-1809383099
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try renaming your `~/.fldigi` folder. I've seen fldigi fail to start when there is a corrupted config. It probably works as root because that changes where it looks for `.fldigi`.
