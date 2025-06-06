From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: helvetica-neue-lt-std
Date: Fri, 06 Jun 2025 21:04:07 +0000
Message-ID: <414512.c2950792236@nixpkgs.nixlore.dev>
In-Reply-To: <414512@nixpkgs.nixlore.dev>
References: <414512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414512#issuecomment-2950792236
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an unfree package, so it is never built in CI. The font will only be fetched from archive.org when someone builds the package on their machine.

#359366 is about potential alternatives to archive.org.
