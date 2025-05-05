From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add missing dependencies to update script
Date: Mon, 05 May 2025 15:16:35 +0000
Message-ID: <404392.r2815176634@nixpkgs.nixlore.dev>
In-Reply-To: <404392@nixpkgs.nixlore.dev>
References: <404392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404392#pullrequestreview-2815176634
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> source "${K3S_STORE_PATH}/scripts/version.sh"

This script requires `go`. Makes sense.

Reviewed-by: superherointj <superherointj@users.noreply.github.com>
