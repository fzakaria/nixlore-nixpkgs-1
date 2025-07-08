From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.latest.npins: init
Date: Tue, 08 Jul 2025 19:41:28 +0000
Message-ID: <407874.r2998910154@nixpkgs.nixlore.dev>
In-Reply-To: <407874@nixpkgs.nixlore.dev>
References: <407874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407874#pullrequestreview-2998910154
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Same situation as https://github.com/NixOS/nixpkgs/pull/407870. I don't mind stamping but we might want to refactor the derivation itself to not have a dep on this and instead run the tests separately.

Reviewed-by: lf- <lf-@users.noreply.github.com>
