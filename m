From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbd: init at 0-unstable-2024-02-17
Date: Sat, 17 Feb 2024 16:52:26 +0000
Message-ID: <289525.c1950254739@nixpkgs.nixlore.dev>
In-Reply-To: <289525@nixpkgs.nixlore.dev>
References: <289525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289525#issuecomment-1950254739
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > **host** package seems to be also required.
> > 
> > 
> > It is part of `bind`.
> 
> It seems like bind do not include the host command:
> 
> `sh-5.2# ls /nix/store/xsh7kvimik2ssp050c2j0c5jvgls3pir-bind-9.18.21/bin arpaname dnssec-dsfromkey dnssec-keygen dnssec-signzone named named-compilezone nsec3hash tsig-keygen ddns-confgen dnssec-importkey dnssec-revoke dnssec-verify named-checkconf named-journalprint rndc dnssec-cds dnssec-keyfromlabel dnssec-settime mdig named-checkzone named-rrchecker rndc-confgen`
> 
> When executing: nix run github:D3vil0p3r/nixpkgs/patch-22#lbd --extra-experimental-features 'nix-command flakes' -- [www.google.es](http://www.google.es)
> 
> I get: line 31: host: command not found

Can you check now?
