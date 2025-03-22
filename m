From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: fix dependencies
Date: Sat, 22 Mar 2025 15:45:10 +0000
Message-ID: <392101.c2745326862@nixpkgs.nixlore.dev>
In-Reply-To: <392101@nixpkgs.nixlore.dev>
References: <392101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392101#issuecomment-2745326862
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As to changes: I see you added libmpeg2. Is this intended, and is this a good idea? libmpeg2 is unmaintained upstream for over a decade at this point, adding it as new dependency feels wrong.

It was already present under its non-alias alias `mpeg2dec`, I just decided to move to the canonical name. If we remove it it seems people will no longer be able to play MPEG-2 files; however I have no idea how common they are.
