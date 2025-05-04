From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: avoid broken korthout/backport-action output
Date: Sun, 04 May 2025 17:24:27 +0000
Message-ID: <404159.r2813519674@nixpkgs.nixlore.dev>
In-Reply-To: <404159@nixpkgs.nixlore.dev>
References: <404159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404159#pullrequestreview-2813519674
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like it should work better. https://github.com/korthout/backport-action/blob/v3.2.0/src/backport.ts#L723-L724

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
