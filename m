From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretty-php: init at 0.4.92
Date: Thu, 13 Mar 2025 04:07:02 +0000
Message-ID: <389375.r2680455100@nixpkgs.nixlore.dev>
In-Reply-To: <389375@nixpkgs.nixlore.dev>
References: <389375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389375#pullrequestreview-2680455100
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please use versionCheckHook, have a look at Typst for example.

You might also need to use writableTmpDirAsHomeHook
