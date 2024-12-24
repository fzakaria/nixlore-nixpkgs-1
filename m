From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: be extremely principled about cross builds
Date: Tue, 24 Dec 2024 20:26:33 +0000
Message-ID: <356769.c2561387766@nixpkgs.nixlore.dev>
In-Reply-To: <356769@nixpkgs.nixlore.dev>
References: <356769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356769#issuecomment-2561387766
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll address these review comments in a sec but more importantly Ross' comments reveal that this seems to have broken pkgsLLVM.rustc... the error messages are quite confusing but I'll get to the bottom of it.
