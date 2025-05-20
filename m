From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix nixpkgs-manual not being built under `index.html`
Date: Tue, 20 May 2025 10:40:52 +0000
Message-ID: <400816.c2893869562@nixpkgs.nixlore.dev>
In-Reply-To: <400816@nixpkgs.nixlore.dev>
References: <400816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400816#issuecomment-2893869562
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. Please keep in mind that since we copied `index.html` to `manual.html`, the references to the anchor links will not reference the same file and will trigger a page reload when using the latter.
