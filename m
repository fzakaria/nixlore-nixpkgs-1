From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sun, 19 Nov 2023 16:13:18 +0000
Message-ID: <265375.c1817901032@nixpkgs.nixlore.dev>
In-Reply-To: <265375@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#issuecomment-1817901032
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use its functionality daily and am quite happy with it, I think killing it off completely is unconscionable.

But it’s completely broken in its current form, leaving it as it is makes it harder than necessary to experiment with or recommend alternatives, and excising it needs to go through staging.

This PR keeps functionality the same while accomplishing that. Once it’s in we can work on improving its operation without staging headaches and with a more consistent and “knowing what you signed up for” interface.
