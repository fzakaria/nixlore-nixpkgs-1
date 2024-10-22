From: "faye2go" <faye2go@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaync cannot download album art
Date: Tue, 22 Oct 2024 01:50:35 +0000
Message-ID: <340623.c2428046884@nixpkgs.nixlore.dev>
In-Reply-To: <340623@nixpkgs.nixlore.dev>
References: <340623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340623#issuecomment-2428046884
X-GitHub-Login: faye2go
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stumbled onto the same problem. 

putting `services.gvfs.enable = true;` in my configuration.nix fixed it
