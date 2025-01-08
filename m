From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp - pdf annotation tool can't export pdf (cairo error)
Date: Wed, 08 Jan 2025 10:47:33 +0000
Message-ID: <365575.c2577365784@nixpkgs.nixlore.dev>
In-Reply-To: <365575@nixpkgs.nixlore.dev>
References: <365575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365575#issuecomment-2577365784
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary workaround, you can use the xournalpp from 24.05. I can confirm it can export a PDF that the latest version can't: `nix shell -f channel:nixos-24.05 xournalpp`.
