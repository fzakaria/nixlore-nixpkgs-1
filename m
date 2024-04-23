From: "aalmiray" <aalmiray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JReleaser
Date: Tue, 23 Apr 2024 10:10:31 +0000
Message-ID: <303400.c2071924915@nixpkgs.nixlore.dev>
In-Reply-To: <303400@nixpkgs.nixlore.dev>
References: <303400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303400#issuecomment-2071924915
X-GitHub-Login: aalmiray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understood. Does creating the package require strict building from source?

We publish SLSA provenance, SBOMs, and PGP signatures alongside our release artifacts that may be used to verify the authenticity and origin of said artifacts. Also, the generic `.zip` artifact should be reproducible as well.
