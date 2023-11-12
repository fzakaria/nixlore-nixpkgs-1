From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 12 Nov 2023 13:38:24 +0000
Message-ID: <265735.c1807131623@nixpkgs.nixlore.dev>
In-Reply-To: <265735@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#issuecomment-1807131623
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've switched to `system` and also added a doctr OCR test for PDFs that exercises the `pypdfium2` code path.
