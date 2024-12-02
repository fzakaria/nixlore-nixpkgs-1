From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-render-docs: Parsing error when nesting blocks without ::::
Date: Mon, 02 Dec 2024 16:22:04 +0000
Message-ID: <360750.c2512036762@nixpkgs.nixlore.dev>
In-Reply-To: <360750@nixpkgs.nixlore.dev>
References: <360750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360750#issuecomment-2512036762
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have some error log as a reference?

I didn't see any error or warning during `nix-build doc`, this was simply accepted (like syntactically-valid input) and rendered, with the last `:::` appearing in the output as plain text.
