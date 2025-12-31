From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Wed, 31 Dec 2025 08:12:26 +0000
Message-ID: <408290.c3701699400@nixpkgs.nixlore.dev>
In-Reply-To: <408290@nixpkgs.nixlore.dev>
References: <408290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408290#issuecomment-3701699400
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pr has landed at some point https://nixpkgs-tracker.ocfox.me/?pr=403971

EDIT: its now `versionCheckKeepEnvironment = [ "HOME" ];`

new version is 1.10.0

I got a working derivation here, https://github.com/phanirithvij/terminaltrove-flake/commit/b774672ad5e2cec83c01efab294b5a8ae8c33762
