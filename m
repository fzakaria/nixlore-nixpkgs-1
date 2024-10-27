From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_texlive_2023_=E2=86=92_texlive_2024?=
Date: Sun, 27 Oct 2024 19:26:17 +0000
Message-ID: <350953.c2440145754@nixpkgs.nixlore.dev>
In-Reply-To: <350953@nixpkgs.nixlore.dev>
References: <350953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350953#issuecomment-2440145754
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be great to have TeX Live 2024 included in NixOS 24.11. I'd even argue it may be best to use the initial version of the yearly release and skip the continuous updates from ctan. I had some random breakages due to the rolling updates of ctan (could it be that some/most package authors only test them in time for the yearly release?). IIRC nixpkgs currently contains TeX Live 2023 with all ctan package updates applied, and this version for exmaple is not usable for me because the package `acro` is broken. It seems to be fixed in TeX Live 2024 however. Currently, I use TeX Live 2023 from NixOS 23.11 to mitigate this. BTW: Thanks for your work, I have been following your attempt to have multiple versions of TeX Live in nixpkgs closely!

TLDR: I would be so grateful if you could make that update happen for NixOS 24.11 😄
