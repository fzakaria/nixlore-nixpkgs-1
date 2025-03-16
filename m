From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnu-efi: 3.0.18 -> 4.0.0, adopt, modernise; gnu-efi_3: init at 3.0.19
Date: Sun, 16 Mar 2025 12:00:34 +0000
Message-ID: <388761.c2727357608@nixpkgs.nixlore.dev>
In-Reply-To: <388761@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761#issuecomment-2727357608
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it looks like ipxe does build on aarch64-linux on master with GNU-EFI 4. Maybe it was broken on master previously unrelated to this PR. I'm not making ipxe use GNU-EFI 3 then, however I haven't tested the resulting binaries.
