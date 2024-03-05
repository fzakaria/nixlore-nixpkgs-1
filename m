From: "lfdominguez" <lfdominguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Tue, 05 Mar 2024 12:39:34 +0000
Message-ID: <284010.c1978687245@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1978687245
X-GitHub-Login: lfdominguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about `Zed` vs `zed` on final bin directory, the `pname` is `zed` so for example `nix run ....` will try to execute `/bin/zed` and will fail.

I think that on Mac this is not detected because by default Mac is case-insensitive.
