From: "Illusion65" <Illusion65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss: fails to install provided programs, but no error msg on build/nix-shell -p
Date: Tue, 14 Jan 2025 16:12:38 +0000
Message-ID: <373725.c2590392163@nixpkgs.nixlore.dev>
In-Reply-To: <373725@nixpkgs.nixlore.dev>
References: <373725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373725#issuecomment-2590392163
X-GitHub-Login: Illusion65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, thank you. That makes more sense. I've been able to get my service served by caddy to a remote host on that VPN when requesting via `curl`; and also checked the SSL Cert to verify that it is serving a self-signed cert. So it appears that all is working on the server end - though not loading on my browser.

I still have `nss.tools` loaded.  I'll try again removing them...

@mweinelt  - is the documentation for `nss` and `nss_latest` wrong/obsolete? Those are the packages identified by package search as providing `certutil` (and other programs), while there's no listing for `nss.tools`, and `nssTools` (which is listed) apparently provides no programs, but actually does provide `certutil`.

If they should be updated, I can work on a documentation PR to fix them. In any case, thanks for your help!

Regards,
Doug
