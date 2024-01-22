From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/obs-studio: init
Date: Mon, 22 Jan 2024 14:56:03 +0000
Message-ID: <282903.c1904177388@nixpkgs.nixlore.dev>
In-Reply-To: <282903@nixpkgs.nixlore.dev>
References: <282903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282903#issuecomment-1904177388
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OBS seems to have pretty good logging. It might be possible to create a test that starts OBS from some sort of external program that captures the output, waits for a cue in the log to shut it down and look for a string saying that the plugin has been loaded.
