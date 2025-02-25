From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] cairo: pull upstream fix for "out of memory" errors
Date: Tue, 25 Feb 2025 15:18:36 +0000
Message-ID: <385025.c2682346401@nixpkgs.nixlore.dev>
In-Reply-To: <385025@nixpkgs.nixlore.dev>
References: <385025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385025#issuecomment-2682346401
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built `xournalpp` on release-24.11 and confirmed this patch fixes the crashes while exporting PDFs.
