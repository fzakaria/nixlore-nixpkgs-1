From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails due to builder.pl - Possible unintended interpolation of @storeDir in string
Date: Tue, 01 Oct 2024 14:58:48 +0000
Message-ID: <335161.c2386241695@nixpkgs.nixlore.dev>
In-Reply-To: <335161@nixpkgs.nixlore.dev>
References: <335161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335161#issuecomment-2386241695
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this was because of a corrupted nix store, never had the problem after repairing.
