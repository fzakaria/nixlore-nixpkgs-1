From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: Undeclared dependency on the cacert package
Date: Mon, 12 May 2025 05:48:00 +0000
Message-ID: <406157.c2870917102@nixpkgs.nixlore.dev>
In-Reply-To: <406157@nixpkgs.nixlore.dev>
References: <406157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406157#issuecomment-2870917102
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this has nothing to do with Git, but the sandbox. To prove it, you can probably try to build that with `--option sandbox false` (though I doubt that’d work out of the gate unless you also give it a path to your system’s CA bundle via an environment variable).
