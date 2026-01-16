From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: replace 'text' with structured PAM rules
Date: Fri, 16 Jan 2026 20:31:30 +0000
Message-ID: <420889.r3672623438@nixpkgs.nixlore.dev>
In-Reply-To: <420889@nixpkgs.nixlore.dev>
References: <420889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420889#pullrequestreview-3672623438
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've only skimmed the rule translations, but this looks good. IIUC the main _functional_ change is pulling `autoOrderRules` out verbatim.

The `autoOrderRules` implementation is a bit hard to understand with the combination of `flip` and `pipe`, but that was already in the original code.

Reviewed-by: l0b0 <l0b0@users.noreply.github.com>
