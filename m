From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hardware.pulseaudio.enable` defaults to false, but I get assertion error if I remove the explicitly-set option from configuration file.
Date: Thu, 07 Mar 2024 18:19:30 +0000
Message-ID: <261320.c1984160884@nixpkgs.nixlore.dev>
In-Reply-To: <261320@nixpkgs.nixlore.dev>
References: <261320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261320#issuecomment-1984160884
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I just set `hardware.pulseaudio.enable = lib.mkForce false;`, but I don't see any reason why this should be necessary. I could open a new issue to remove that line, but it could be tracked here (yarny0 mentioned  the rationale to remove it above).
