From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: propagate build inputs as need be for plugins
Date: Mon, 04 Dec 2023 13:32:09 +0000
Message-ID: <272035.c1838651681@nixpkgs.nixlore.dev>
In-Reply-To: <272035@nixpkgs.nixlore.dev>
References: <272035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272035#issuecomment-1838651681
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed this makes `yosys-synlig` build on aarch64-darwin (with patched `doCheck=false;` on Yosys), other of the plugins are not supported on that platform.
