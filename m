From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Improve JDK infrastucture
Date: Mon, 14 Jul 2025 18:41:18 +0000
Message-ID: <313216.c3070595497@nixpkgs.nixlore.dev>
In-Reply-To: <313216@nixpkgs.nixlore.dev>
References: <313216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313216#issuecomment-3070595497
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea 1:

Create a Nix JDK Package dashboard. This would be a Nixpkgs utility module/package that uses metadata from the various JDK packages to generate a (JSON?) file containing a table that lists all the major versions of each package and has columns like "current version", "is free", "platforms supported", "has JavaFX", "is alias", etc.

The JSON could be transformed to HTML for easy viewing, either as a build option, a separate module, etc.

As I am new to Nixpkgs, I would love input or suggestions as to how this could be done.

Stretch goal: For Nix JDK packages that provide an updater (to find the latest version) list which packages are up-to-date or EOL.

~~If there is interest, I will create an issue for this where we can continue discussion.~~

I created an issue for this task as I have started working on it:

* Issue #425860
