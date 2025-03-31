From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk: cannot create afp files
Date: Mon, 31 Mar 2025 12:49:58 +0000
Message-ID: <389617.c2766127737@nixpkgs.nixlore.dev>
In-Reply-To: <389617@nixpkgs.nixlore.dev>
References: <389617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389617#issuecomment-2766127737
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @kfiz you're right! Talked to @rdmark and the new option when moved from 3 to 4 is `-Dwith-statedir-path=...` - what would be the right location in nixos for this? 4.2.0 was just released so we could do the update and this fix in the same PR. Also if the `--localstatedir` isn't respected at runtime for some files it might be a bug in netatalk?
