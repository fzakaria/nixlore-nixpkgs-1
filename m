From: "traverseda" <traverseda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hostnamectl hostname --static` should be allowed
Date: Mon, 22 Sep 2025 17:01:50 +0000
Message-ID: <285464.c3320211527@nixpkgs.nixlore.dev>
In-Reply-To: <285464@nixpkgs.nixlore.dev>
References: <285464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285464#issuecomment-3320211527
X-GitHub-Login: traverseda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheDelus Trying this out in build-vm with 25.05 and while this does set /etc/hostname correctly the `hostname` command reports that the hostname is just `nixos`.

It does seem to set the static hostname, just not the transient hostname.
