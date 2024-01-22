From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/obs-studio: init
Date: Mon, 22 Jan 2024 14:59:57 +0000
Message-ID: <282903.c1904185650@nixpkgs.nixlore.dev>
In-Reply-To: <282903@nixpkgs.nixlore.dev>
References: <282903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282903#issuecomment-1904185650
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OBS seems to have pretty good logging. It might be possible to create a test that starts OBS from some sort of external program that captures the output, waits for a cue in the log to shut it down and look for a string saying that the plugin has been loaded.

Indeed, that would be nice. However, I have no clue in how to write that... I guess that I would have to import the x11 stuff in the test derivation.
Would you know any similar example that I could get inspiration from ?
