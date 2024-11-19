From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: add missing rust-darwin-setup script for ld-wrapper
Date: Tue, 19 Nov 2024 16:16:08 +0000
Message-ID: <357314.r2445963340@nixpkgs.nixlore.dev>
In-Reply-To: <357314@nixpkgs.nixlore.dev>
References: <357314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357314#pullrequestreview-2445963340
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, I missed this when adding the file. It’s a pain that stuff depends on implementation details of these wrappers in such a fragile way, and we should fix that, but it’s not your fault it’s like that. LGTM.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
