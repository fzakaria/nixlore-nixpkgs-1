From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] godot_4{,-mono}: 4.3-stable -> 4.4-stable
Date: Sat, 08 Mar 2025 15:27:28 +0000
Message-ID: <387031.c2708353565@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031#issuecomment-2708353565
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've cleaned up the top level attributes a bit.  I've also added a test for building and running a test project using the export templates.

I'm pretty happy with this now, so any review would be appreciated.  I have some ideas for further work (e.g. souce-built export template), but there's no reason to do more in this PR.
