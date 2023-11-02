From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: 23.08.0 -> 23.11.0
Date: Thu, 02 Nov 2023 07:40:10 +0000
Message-ID: <264817.c1790219195@nixpkgs.nixlore.dev>
In-Reply-To: <264817@nixpkgs.nixlore.dev>
References: <264817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264817#issuecomment-1790219195
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like poppler was removed from texlive in 7bf9a3b2505af37213753b062dd594b91ee513bb.

Is gpgme an alternative crypto library to nss or does each provide a different feature set thus it makes sense to enable both of them? If the latter, it might be good idea to enable it in `!minimal`  so that the provided features are available out of the box. If it does not bloat the closure too much.
