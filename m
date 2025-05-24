From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimevr: doesnt detect/add slimevr trackers
Date: Sat, 24 May 2025 18:58:46 +0000
Message-ID: <410578.c2906977555@nixpkgs.nixlore.dev>
In-Reply-To: <410578@nixpkgs.nixlore.dev>
References: <410578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410578#issuecomment-2906977555
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a bug but what's happening is that slimevr needs udev rules for this, we need to add them as a package and add `programs.slimevr.enable` so its all seamless
