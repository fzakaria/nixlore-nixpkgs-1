From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos: support dm-verity"
Date: Thu, 05 Sep 2024 19:59:39 +0000
Message-ID: <339886.c2332530070@nixpkgs.nixlore.dev>
In-Reply-To: <339886@nixpkgs.nixlore.dev>
References: <339886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339886#issuecomment-2332530070
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular, we want to:

- Try to simplify the test, possibly via defer-partitions.
- Possibly use virtualisation.fileSystems.<name>.overlay
- Keep root= on the cmdline
- Use a single overlay rather than /var,/etc,/tmp - but that may fall under simplifying the test
