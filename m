From: "panurg" <panurg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.battery-health-charging: "Please install polkit from extension settings" error
Date: Wed, 09 Apr 2025 16:24:56 +0000
Message-ID: <270434.c2790286352@nixpkgs.nixlore.dev>
In-Reply-To: <270434@nixpkgs.nixlore.dev>
References: <270434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270434#issuecomment-2790286352
X-GitHub-Login: panurg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me in NixOS 24.11.  However this plugin installs a script into /usr/local/bin, which is obviously goes against NixOS ideas.  It should be patched to conform reproducibility standards.
