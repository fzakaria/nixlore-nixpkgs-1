From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: Module not found: six.moves
Date: Tue, 20 Aug 2024 02:16:32 +0000
Message-ID: <335945.c2297834979@nixpkgs.nixlore.dev>
In-Reply-To: <335945@nixpkgs.nixlore.dev>
References: <335945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335945#issuecomment-2297834979
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I found https://github.com/NixOS/nixpkgs/blob/c9b8802fd130d9536644876525401c7ca544b563/pkgs/development/interpreters/spidermonkey/common.nix#L89 in a different package, but maybe it's relevant. Perhaps a specific Python version needs to be used?
