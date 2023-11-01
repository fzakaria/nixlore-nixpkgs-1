From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: make KDE File Dialog default on KDE ISO and installation
Date: Wed, 01 Nov 2023 17:34:10 +0000
Message-ID: <264806.c1789371087@nixpkgs.nixlore.dev>
In-Reply-To: <264806@nixpkgs.nixlore.dev>
References: <264806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264806#issuecomment-1789371087
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox upstream does not enable XDG portals by default when not running in the sandbox, due to multiple known bugs. This is a bad idea.
