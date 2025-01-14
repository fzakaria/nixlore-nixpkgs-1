From: "Illusion65" <Illusion65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss: fails to install provided programs, but no error msg on build/nix-shell -p
Date: Tue, 14 Jan 2025 15:22:56 +0000
Message-ID: <373725.c2590230277@nixpkgs.nixlore.dev>
In-Reply-To: <373725@nixpkgs.nixlore.dev>
References: <373725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373725#issuecomment-2590230277
X-GitHub-Login: Illusion65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick response! I searched the package index and found `nssTools` also. Both `nssTools` and `nss.tools` install, and then link **certutil** in `/run/current-system/sw/bin/`, but Caddy still does not find it. I'm not sure what Caddy's $PATH is, but I expect it should have that in its path. I don't see any related caddy options in the "Appendix A" configuration options.

Now that my system has `certutil`, should this caddy problem be a separate bug report, or is this an easy fix?

Thanks again!
Doug
