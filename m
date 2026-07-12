From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/userborn: breaks `nixos-install`
Date: Sun, 12 Jul 2026 22:13:15 +0000
Message-ID: <408507.c4952976256@nixpkgs.nixlore.dev>
In-Reply-To: <408507@nixpkgs.nixlore.dev>
References: <408507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408507#issuecomment-4952976256
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should be managing users during the installation phase. This should be done on first boot by userborn (and that's also how it currently works).
