From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perlless: correct documented warning
Date: Mon, 19 Aug 2024 15:09:38 +0000
Message-ID: <328513.c2296813938@nixpkgs.nixlore.dev>
In-Reply-To: <328513@nixpkgs.nixlore.dev>
References: <328513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328513#issuecomment-2296813938
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would agree but then the option of system.disableInstallerTools would no longer be honoured. 

Don't think that would be a problem. The intention of the profile is to remove Perl but sadly you cannot exclude packages from `environment.systemPackackages` so we have to first remove all installer tools and then re-enable only those that don't use Perl.
