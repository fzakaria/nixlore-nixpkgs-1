From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Nautilus not recognizing hardware keys for SFTP.
Date: Wed, 17 Apr 2024 11:36:28 +0000
Message-ID: <304647.c2061055807@nixpkgs.nixlore.dev>
In-Reply-To: <304647@nixpkgs.nixlore.dev>
References: <304647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304647#issuecomment-2061055807
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please test it with `services.yubikey-agent.enable = true;`

Tried both with and w/o setting the `SSH_AUTH_SOCK` - both cases it breaks gpg agent (console auth) and Nautilus does not work, still.
