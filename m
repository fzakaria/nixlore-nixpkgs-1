From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/test-driver: OCR tesseract race condition
Date: Mon, 23 Dec 2024 23:18:11 +0000
Message-ID: <302965.c2560419946@nixpkgs.nixlore.dev>
In-Reply-To: <302965@nixpkgs.nixlore.dev>
References: <302965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302965#issuecomment-2560419946
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to re-open this, because we're encountering essentially the same problem in the `unl0kr` test in #362825. I think we will also end up just waiting for a different indicative condition, rather than trying to fix this in the short term. But this does appear to be a recurring problem, and it'd be good to figure it out.
