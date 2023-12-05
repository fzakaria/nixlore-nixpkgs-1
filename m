From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvim: only wrap rc if not empty
Date: Tue, 05 Dec 2023 00:13:32 +0000
Message-ID: <271907.c1839781096@nixpkgs.nixlore.dev>
In-Reply-To: <271907@nixpkgs.nixlore.dev>
References: <271907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271907#issuecomment-1839781096
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to subscribe to https://github.com/NixOS/nixpkgs/issues/177375. I guess the way forward is to just be explicit about wrapRc rather than having a default that changes depending on some conditions.
