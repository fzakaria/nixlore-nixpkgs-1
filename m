From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark: wireshark binary missing on Darwin
Date: Thu, 26 Jun 2025 08:19:49 +0000
Message-ID: <413540.c3007619787@nixpkgs.nixlore.dev>
In-Reply-To: <413540@nixpkgs.nixlore.dev>
References: <413540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413540#issuecomment-3007619787
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This path was not created either... neither in / nor ~.

The path I meant is from the result of:
```
nix build nixpkgs#wireshark --no-link --print-out-paths
```
Then append `/Applications/Wireshark.app/Contents/MacOS/Wireshark` to that.

However, the issue should be fixed in #420103.
