From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: 2.4.0 upgrade broken
Date: Sat, 17 May 2025 12:19:28 +0000
Message-ID: <402135.c2888349599@nixpkgs.nixlore.dev>
In-Reply-To: <402135@nixpkgs.nixlore.dev>
References: <402135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402135#issuecomment-2888349599
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhoriguchi Is there any motivation to disable the CloudUI by default? Needing the override means having to rebuild the netdata package on most NixOS upgrades.
