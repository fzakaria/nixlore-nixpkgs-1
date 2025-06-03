From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tasks/filesystems/btrfs: Use fully qualified lib namespace instead of inherit it
Date: Tue, 03 Jun 2025 23:05:42 +0000
Message-ID: <404393.c2937660073@nixpkgs.nixlore.dev>
In-Reply-To: <404393@nixpkgs.nixlore.dev>
References: <404393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404393#issuecomment-2937660073
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think there’s any consensus for this. Why is scattering `lib.` throughout the code better than the equivalent of import statements in other languages?
