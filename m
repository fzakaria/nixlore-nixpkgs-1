From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: crashes on launch on aarch64-darwin
Date: Thu, 08 May 2025 11:07:10 +0000
Message-ID: <404821.c2862652928@nixpkgs.nixlore.dev>
In-Reply-To: <404821@nixpkgs.nixlore.dev>
References: <404821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404821#issuecomment-2862652928
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe it's codesigning related.
Could you try adding `darwin.autoSignDarwinBinariesHook` to the `nativeBuildInputs` of the logseq package?
