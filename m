From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedgedriver: init at 130.0.2849.1
Date: Tue, 22 Oct 2024 11:04:12 +0000
Message-ID: <348821.r2384848003@nixpkgs.nixlore.dev>
In-Reply-To: <348821@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821#pullrequestreview-2384848003
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We really should have an update script for this.

Perhaps you can take inspiration from https://github.com/NixOS/nixpkgs/blob/98b70abd0b12662a2ff64ddc2beec9b6f924d6a4/pkgs/by-name/wa/waveterm/update.sh and https://github.com/aucub/nixpkgs/blob/98b70abd0b12662a2ff64ddc2beec9b6f924d6a4/pkgs/by-name/wa/waveterm/package.nix#L38-L60 which implements a similar multi arch update system.
