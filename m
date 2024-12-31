From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos-option: rewrite as a nix script, 2nd try
Date: Tue, 31 Dec 2024 20:29:57 +0000
Message-ID: <369151.c2566698859@nixpkgs.nixlore.dev>
In-Reply-To: <369151@nixpkgs.nixlore.dev>
References: <369151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369151#issuecomment-2566698859
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No `lib.fileset` here so I think it’s a legitimate failure (i.e. the dependencies need to be on the ISO but they’re not). cc @ElvishJerricco as the ISO maintainer
