From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Include upstream patch detecting virtualbox on proprietary system
Date: Mon, 25 Mar 2024 20:48:53 +0000
Message-ID: <298901.c2018888200@nixpkgs.nixlore.dev>
In-Reply-To: <298901@nixpkgs.nixlore.dev>
References: <298901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298901#issuecomment-2018888200
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @ElvishJerricco here, please work with upstream to get this fix backported into systemd-stable, and it'll trickle down into nixpkgs eventually - and for everyone else wanting this now, `systemd.package` is the right place.
