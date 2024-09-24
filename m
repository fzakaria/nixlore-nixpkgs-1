From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma[56]: SDDM wayland session with no home requires `/bin/bash` (LDAP issue)
Date: Tue, 24 Sep 2024 12:10:23 +0000
Message-ID: <344185.c2371092559@nixpkgs.nixlore.dev>
In-Reply-To: <344185@nixpkgs.nixlore.dev>
References: <344185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344185#issuecomment-2371092559
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use `/bin/sh`, I guess, or maybe you can figure out how to make the NSS module make this conditional. I don't really know, either way, this is not an SDDM bug.
