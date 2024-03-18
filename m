From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tinymist
Date: Mon, 18 Mar 2024 21:56:21 +0000
Message-ID: <296943.c2005115354@nixpkgs.nixlore.dev>
In-Reply-To: <296943@nixpkgs.nixlore.dev>
References: <296943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296943#issuecomment-2005115354
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error described above was fixed in this commit: https://github.com/Myriad-Dreamin/tinymist/commit/fb503ede1a7d904bea8c4e1028155e82b495e892

I could get it to build using the latest commit. Don't forget to update the `Cargo.lock` file.
I recommend using the following as the version: `0.11.0-unstable-2024-03-18`
