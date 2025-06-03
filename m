From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tree-sitter-sql: init at 0.3.8
Date: Tue, 03 Jun 2025 15:05:28 +0000
Message-ID: <413616.c2935831221@nixpkgs.nixlore.dev>
In-Reply-To: <413616@nixpkgs.nixlore.dev>
References: <413616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413616#issuecomment-2935831221
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The usage of the `passthru` instead of a `let in`, helps users of this package be able to override the GitHub revision of the pasrsers files.
