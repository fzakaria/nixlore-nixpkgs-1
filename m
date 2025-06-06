From: "invertedEcho" <invertedEcho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beammp-launcher: init at 2.4.0
Date: Fri, 06 Jun 2025 17:23:30 +0000
Message-ID: <413940.c2949942143@nixpkgs.nixlore.dev>
In-Reply-To: <413940@nixpkgs.nixlore.dev>
References: <413940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413940#issuecomment-2949942143
X-GitHub-Login: invertedEcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and one more thing, one would require to add two CA Certificates to `security.pki.certificates` to run the binary produced as mozilla seemingly broke something in their last update, Nixpkgs stable is affected. I dont think it would be wise to add some random certificate (obtained via openssl and their website url) as a build step? I also don't even know if thats possible.
See https://github.com/BeamMP/BeamMP-Launcher/issues/186

Edit: It's probably best to just wait until upstream fixed this issue
