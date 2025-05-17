From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: remove unneeded dependencies
Date: Sat, 17 May 2025 15:20:17 +0000
Message-ID: <407724.c2888454961@nixpkgs.nixlore.dev>
In-Reply-To: <407724@nixpkgs.nixlore.dev>
References: <407724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407724#issuecomment-2888454961
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only other thing I'm worried about for this package is the fact that it's still stuck on an older openh264 version (2.4.1) and the issue has been there for months now. 

I really do wish we could remove the openh264 override since it doesn't feel good shipping software with known [vulnerabilities in them](https://github.com/cisco/openh264/security/advisories/GHSA-m99q-5j7x-7m9x). From my own understanding this isn't too serious of an issue since ruffle is geared towards running older, unmaintained flash files rather than say something like Firefox. Also, if we didn't do this, ruffle will just silently do it for us so -_-
