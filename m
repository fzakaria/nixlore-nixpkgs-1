From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vmagent: build from victoriametrics derivation
Date: Sun, 23 Jun 2024 18:42:23 +0000
Message-ID: <308271.c2185266400@nixpkgs.nixlore.dev>
In-Reply-To: <308271@nixpkgs.nixlore.dev>
References: <308271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308271#issuecomment-2185266400
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a change that flips the `vmagent` args default on the package again to `true` and removed the release-note entry, as the change is no longer breaking and keeps the old behavior.

In case we decide to change that as some point in the future we can also then to it in an extra pr in my opinion.

Also rebased on top of recent master.
