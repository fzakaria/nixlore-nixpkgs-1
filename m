From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "NixOS Integration Tests: Enable again for darwin"
Date: Wed, 10 Apr 2024 20:20:07 +0000
Message-ID: <303187.c2048369873@nixpkgs.nixlore.dev>
In-Reply-To: <303187@nixpkgs.nixlore.dev>
References: <303187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303187#issuecomment-2048369873
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what the problem really is here. Do you have a link to a log file with more context?

Reverting this is bad because it breaks NixOS intefgration tests for macOS users which work just fine.
