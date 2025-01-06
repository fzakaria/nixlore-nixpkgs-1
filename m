From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Mon, 06 Jan 2025 09:36:31 +0000
Message-ID: <370750.r2531749807@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#pullrequestreview-2531749807
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Conceptually LGTM, bash looks roughly OK and I don't trust myself to comment any further than that. Has anyone tried running the data on the number of broken symlinks in the current Hydra outputs?

Reviewed-by: K900 <K900@users.noreply.github.com>
