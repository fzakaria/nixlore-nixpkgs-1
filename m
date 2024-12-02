From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Disable failing doCheck on aarch64-darwin
Date: Mon, 02 Dec 2024 07:54:30 +0000
Message-ID: <359214.c2510812585@nixpkgs.nixlore.dev>
In-Reply-To: <359214@nixpkgs.nixlore.dev>
References: <359214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359214#issuecomment-2510812585
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't say why exactly this happens but the Darwin stdenv has been redesigned in 24.11/unstable, removing these hooks entirely. So I don't see this coming back all of the sudden.
