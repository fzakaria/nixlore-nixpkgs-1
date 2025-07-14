From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crates-lsp: init at version 0.4.3
Date: Mon, 14 Jul 2025 10:49:09 +0000
Message-ID: <380675.c3068944188@nixpkgs.nixlore.dev>
In-Reply-To: <380675@nixpkgs.nixlore.dev>
References: <380675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380675#issuecomment-3068944188
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest to disable the failing package tests conditionally on `x86_64-darwin`, assuming that the package is otherwise viable.
