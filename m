From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: do not build examples and tests if not configured to
Date: Tue, 12 Aug 2025 02:14:52 +0000
Message-ID: <415768.c3177466157@nixpkgs.nixlore.dev>
In-Reply-To: <415768@nixpkgs.nixlore.dev>
References: <415768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415768#issuecomment-3177466157
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll open a PR to turn them on. There are three that fail, all because of Nix build sandboxing reasons.
