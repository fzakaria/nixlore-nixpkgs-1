From: "Phossi" <Phossi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autopsy : problem with sleuth kit JNI. Test Call failed, missing library being looked up in /tmp
Date: Mon, 07 Apr 2025 14:17:23 +0000
Message-ID: <338870.c2783501756@nixpkgs.nixlore.dev>
In-Reply-To: <338870@nixpkgs.nixlore.dev>
References: <338870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338870#issuecomment-2783501756
X-GitHub-Login: Phossi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix shell nixpkgs#autopsy nixpkgs#sleuthkit` resolved the issue for me.
