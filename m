From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: skip test test_open_workspace_with_directory
Date: Sat, 05 Jul 2025 10:20:14 +0000
Message-ID: <422680.r2989740784@nixpkgs.nixlore.dev>
In-Reply-To: <422680@nixpkgs.nixlore.dev>
References: <422680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422680#pullrequestreview-2989740784
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I would suggest adding `cargoTestFlags = [ "--no-fail-fast" ];` as it costs a lot (1h+) to rebuild the package. But this is just a non-blocking suggestion, I am also okay with the change as-is.

Reviewed-by: bryango <bryango@users.noreply.github.com>
