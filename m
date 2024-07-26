From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: 5.3.4 -> 5.4.1
Date: Fri, 26 Jul 2024 09:09:12 +0000
Message-ID: <329842.c2252304801@nixpkgs.nixlore.dev>
In-Reply-To: <329842@nixpkgs.nixlore.dev>
References: <329842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329842#issuecomment-2252304801
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually seems to break `k2pdfopt` as it's trying to build a patched version of this derivation and fails to apply its patch.
