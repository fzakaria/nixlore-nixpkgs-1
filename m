From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.k3b
Date: Mon, 21 Oct 2024 11:39:04 +0000
Message-ID: <348919.c2426428809@nixpkgs.nixlore.dev>
In-Reply-To: <348919@nixpkgs.nixlore.dev>
References: <348919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348919#issuecomment-2426428809
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, `kdePackages.k3b` is at version 24.08. Perhaps it would be a good idea to use that by default instead of the Qt 5 build.
