From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: 0-unstable-2025-02-02 -> 0-unstable-2024-11-04
Date: Mon, 26 May 2025 14:26:27 +0000
Message-ID: <411017.c2909927874@nixpkgs.nixlore.dev>
In-Reply-To: <411017@nixpkgs.nixlore.dev>
References: <411017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411017#issuecomment-2909927874
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooops I ran the `nixpkgs-review` script without even looking at the dates, good catch!

It's a downgrade even looking at commits, it seems to be a [known problem in nixpkgs-update](https://github.com/nix-community/nixpkgs-update/issues/398), it may be due to the attic's update script here in nixpkgs. I'll take a look when I'll have time.
