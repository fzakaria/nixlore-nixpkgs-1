From: "complexspaces" <complexspaces@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Mon, 07 Jul 2025 16:16:12 +0000
Message-ID: <422792.c3045773931@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3045773931
X-GitHub-Login: complexspaces
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you (or anyone else) want to debug it the other direction, you can set `OP_LOG_LEVEL=debug` and `OP_UNREDACT_LOGS=clipboard`. After that, launch the app from the terminal so it has the variables set then try a clipboard operation. Then follow the in-app menu's `Help` -> `Open Logs Folder` to view the log output. That should hopefully let you see `arboard`'s Rust logging and any clipboard connection issues.

As a disclaimer: Please make sure to carefully look at the logs contents before you post them anywhere as `OP_UNREDACT_LOGS` removes some anti-user-data-logging guarantees.
