From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}: ensure build can find the Swift overlay
Date: Tue, 08 Oct 2024 12:42:03 +0000
Message-ID: <346968.c2399740056@nixpkgs.nixlore.dev>
In-Reply-To: <346968@nixpkgs.nixlore.dev>
References: <346968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346968#issuecomment-2399740056
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yeah. That’s a known problem until the bootstrap tools are updated. Someone with root access needs to `sudo codesign -s - -f /nix/store/7l1sw0303mnia33xk8b6ripmqzpigb16-openssl-3.3.2-bin/bin/*`.
