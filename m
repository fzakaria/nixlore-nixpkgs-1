From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.8-1 -> 1.0.8-4
Date: Tue, 25 Feb 2025 22:34:36 +0000
Message-ID: <385076.c2683446868@nixpkgs.nixlore.dev>
In-Reply-To: <385076@nixpkgs.nixlore.dev>
References: <385076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385076#issuecomment-2683446868
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the build. Still need to ensure that the binary actually works as intended - there's been some new completions features since the last version, and I want to make sure we're actually using those. Once I can guarantee that things are functional, I'll undraft this.
