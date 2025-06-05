From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typstPackages.shiroa: shiroa CLI not being installed
Date: Thu, 05 Jun 2025 12:56:44 +0000
Message-ID: <414134.c2944182466@nixpkgs.nixlore.dev>
In-Reply-To: <414134@nixpkgs.nixlore.dev>
References: <414134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414134#issuecomment-2944182466
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to make a binary available in your `$PATH`, use `environment.systemPackages`. If this is a home-manager issue, report there instead.
