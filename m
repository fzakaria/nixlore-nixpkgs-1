From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakoune-lsp: 16.0.0 -> 17.1.1
Date: Wed, 01 May 2024 20:20:00 +0000
Message-ID: <302761.c2089070929@nixpkgs.nixlore.dev>
In-Reply-To: <302761@nixpkgs.nixlore.dev>
References: <302761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302761#issuecomment-2089070929
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (and also the current version of this package) needs a newer Kakoune version, it broke my configuration:

> Error: 2:9: 'add-highlighter': wrong parameter count (NOTE: lsp-inlay-diagnostics-enable requires Kakoune >= 2024)
