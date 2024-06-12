From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenTabletDriver user service is missing
Date: Wed, 12 Jun 2024 10:05:13 +0000
Message-ID: <318274.c2162617901@nixpkgs.nixlore.dev>
In-Reply-To: <318274@nixpkgs.nixlore.dev>
References: <318274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318274#issuecomment-2162617901
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so it assumes you use a Display/Login manager? I do not really know much about all of this, I am too used to log-in via the TTY and simply type the name of my environment. I will read upon how to trigger it with Home Manager, and I will report back on the results.

---

[12/06/2024 10:13 UTC] Edit/Update: After having tried a few things unsuccessfully, I searched through issues, and found these two, which are relevant to me:
- [graphical-session.target doesn't always start when running wayland sessions](https://github.com/NixOS/nixpkgs/issues/169143)
- [Add a generic Wayland session wrapper script for login managers](https://github.com/NixOS/nixpkgs/issues/109546)
Both of which have other linked issues and others.
But even then, they assume Display/Login managers enabled, which I do not have, nor do I want to, for there is nothing that should rely on one if a system is properly configured.
