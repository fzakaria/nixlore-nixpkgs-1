From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init Modular Portable Service Layer, proof of concept
Date: Mon, 13 Nov 2023 09:12:26 +0000
Message-ID: <267111.c1807734092@nixpkgs.nixlore.dev>
In-Reply-To: <267111@nixpkgs.nixlore.dev>
References: <267111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267111#issuecomment-1807734092
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's only a proof of concept at this stage.

Some next steps could be

- add more of the service properties
- write a module for a process manager that isn't the NixOS systemd module
- port a few services

Would you be interested to collaborate on this?

EDIT: I've removed the quoted text about time from the PR description, because I can make time for some collaboration. It'd be stupid not to.
