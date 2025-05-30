From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsv: enable all features, qsvlite: init
Date: Fri, 30 May 2025 15:57:00 +0000
Message-ID: <407590.r2881773966@nixpkgs.nixlore.dev>
In-Reply-To: <407590@nixpkgs.nixlore.dev>
References: <407590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407590#pullrequestreview-2881773966
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If there's an established precedent that supports not merging, then we should just keep as-is and add a qsv-full. My sense is that it isn't clear and this is one of those [rules that ought to be written down](https://github.com/NixOS/nixpkgs/issues/387072). 

That said, I'm in favor of merging this change given that this feature is the default upstream behavior and there's a second smaller 'qsvlite' binary. I don't think it's totally unreasonable to make changes like this if we're getting closer to what upstream provides. Happy to receive push-back here though.

Reviewed-by: detroyejr <detroyejr@users.noreply.github.com>
