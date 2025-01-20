From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Mon, 20 Jan 2025 19:14:26 +0000
Message-ID: <368739.c2603101429@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2603101429
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, 
but the need to add some symlinks are fine but it shouldn't take that much storage still right?
I had 2gb worth of storage, and i don't think it would take 2gb worth of symlinks when the metadata itself was at max 1gb.

I am actually considering to shift to ext4 for `/nix` but the thing is i happened to experience an issue in ext4 while using arch where the data got corrupted while upgrade for systemd on the other hand while using btrfs i didn't experience such issue at all, (Probably due to Cow) but its the only reason i prefer using btrfs in `/nix`
