From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: marked as broken on 32-bit systems
Date: Sun, 13 Apr 2025 15:23:45 +0000
Message-ID: <386961.c2799995675@nixpkgs.nixlore.dev>
In-Reply-To: <386961@nixpkgs.nixlore.dev>
References: <386961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386961#issuecomment-2799995675
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox isn't able to compile on 32-bit natively anymore.  It would need to be cross-compiled.  While that is technically possible, I believe we don't want to maintain that in nixpkgs (or cache.nixos.org).  So `firefox-bin` it is...
