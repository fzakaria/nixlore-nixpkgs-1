From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binaries built from nixpkgs can't access local network outside of GUI or SSH sessions on macOS 15
Date: Wed, 22 Jan 2025 13:05:09 +0000
Message-ID: <375072.c2607198755@nixpkgs.nixlore.dev>
In-Reply-To: <375072@nixpkgs.nixlore.dev>
References: <375072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375072#issuecomment-2607198755
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is the same issue as what I found with the Nix-installed [Localsend](https://localsend.org/) app. It can't discover other devices on the network when running on Sequoia, meanwhile the manually installed app works.

The LocalSend [derivation][1] vendors upstream’s binaries (on Darwin). They should be the same thing.

[1]: https://github.com/NixOS/nixpkgs/blob/25b5be85d093e89a75ac3257fd37cbd4e5105f53/pkgs/by-name/lo/localsend/package.nix#L80-L120
