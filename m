From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: improve mismatching class error mesage
Date: Mon, 27 Jan 2025 21:16:33 +0000
Message-ID: <377345.r2576554869@nixpkgs.nixlore.dev>
In-Reply-To: <377345@nixpkgs.nixlore.dev>
References: <377345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377345#pullrequestreview-2576554869
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we have style rules for error messages yet, formal or otherwise, and I think this looks pretty good, so feel free to go ahead and update the test.
I would only bother testing the first line for a message like this.

thought: (no action required) characterization testing ("golden testing") would be nice. It makes updating the test easy while improving the coverage/precision.
