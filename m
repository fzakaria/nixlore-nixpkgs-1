From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cockpit-machines
Date: Sat, 24 Feb 2024 11:40:42 +0000
Message-ID: <287644.c1962336071@nixpkgs.nixlore.dev>
In-Reply-To: <287644@nixpkgs.nixlore.dev>
References: <287644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287644#issuecomment-1962336071
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lucasew did you try get this working when you worked on cockpit?

I didn't try to package any plugins, but I had to use a trick for cockpit to recognize the core plugin. Plugins should work out of the box but the problem is that these plugins have paths hardcoded so they require patching or upstream collaboration.
