From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix broken tarball URLs
Date: Fri, 29 Nov 2024 18:00:33 +0000
Message-ID: <360157.r2470377820@nixpkgs.nixlore.dev>
In-Reply-To: <360157@nixpkgs.nixlore.dev>
References: <360157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360157#pullrequestreview-2470377820
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Validated that `nix-build --check -A samba.src` and `nix-build --check -A cifs-utils.src` both work now with the same hash. Thanks for the find and fix @ophestra!

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
