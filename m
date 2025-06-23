From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Mon, 23 Jun 2025 12:59:28 +0000
Message-ID: <418473.c2996403757@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-2996403757
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtomvan, as I said, the issue lays somewhere deep inside https://github.com/NixOS/nixpkgs/pull/412425

For context, I have set upped automatic updates each time `nixos-unstable` updates, so I can confidently say that staging merge is responsible for this
