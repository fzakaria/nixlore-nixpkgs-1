From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backblaze-b2: don't print full binary path in help message
Date: Mon, 12 Feb 2024 22:11:51 +0000
Message-ID: <288256.c1939680464@nixpkgs.nixlore.dev>
In-Reply-To: <288256@nixpkgs.nixlore.dev>
References: <288256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288256#issuecomment-1939680464
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested and it works for me. I had a look at the frequency of their releases, it seems to be monthly.

As far as I am concerned, I dont mind cherry-picking this into my fork of nixpkgs (already done btw) and wait for upstream to merge a proper fix. The upstream comments on https://github.com/Backblaze/B2_Command_Line_Tool/pull/993 are not clear to me yet, if the patch breaks in next release, better not to merge it, at least wait until it gets clearer ?
