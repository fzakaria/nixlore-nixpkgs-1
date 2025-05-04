From: "Supermarcel10" <Supermarcel10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitwuzla: fix `kissat not compiled in` error
Date: Sun, 04 May 2025 16:41:54 +0000
Message-ID: <400299.c2849307298@nixpkgs.nixlore.dev>
In-Reply-To: <400299@nixpkgs.nixlore.dev>
References: <400299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400299#issuecomment-2849307298
X-GitHub-Login: Supermarcel10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you need kissat and not kissat.lib in buildInputs, and no kissat in nativeBuildInputs

Yes, you were right. Should be fixed now! @symphorien
