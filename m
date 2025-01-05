From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soju with default config: warning: hostname "[myhostname]" is not a fully qualified domain name
Date: Sun, 05 Jan 2025 15:06:01 +0000
Message-ID: <371147.c2571656534@nixpkgs.nixlore.dev>
In-Reply-To: <371147@nixpkgs.nixlore.dev>
References: <371147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371147#issuecomment-2571656534
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system setting `networking.domain = "internal"` and `services.soju.hostName = lib.mkDefault config.networking.fqdn` removed the warning.
