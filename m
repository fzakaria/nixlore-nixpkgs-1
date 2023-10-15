From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gerbil 0.18
Date: Sun, 15 Oct 2023 18:07:44 +0000
Message-ID: <261120.c1763463745@nixpkgs.nixlore.dev>
In-Reply-To: <261120@nixpkgs.nixlore.dev>
References: <261120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261120#issuecomment-1763463745
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch. We could either add GNU find as an explicit dependency on macOS, or we could use the v0.18-n-... variant that fixes the issue, or we could hit patch v0.18 to work correctly on macOS.
