From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-im: aligning a selection of cells cause crash
Date: Tue, 20 Aug 2024 22:55:45 +0000
Message-ID: <335133.c2299896732@nixpkgs.nixlore.dev>
In-Reply-To: <335133@nixpkgs.nixlore.dev>
References: <335133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335133#issuecomment-2299896732
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks OK to me but I cannot reproduce the bug on Darwin. Needs someone with Linux to test it:

- Move with `hjkl`
- Insert text with `\<text><enter>`
- Repeat for a few cells
- Start visual selection with `v` and select all cells
- Justify with `{` or `}`
- Quit with `:q`
