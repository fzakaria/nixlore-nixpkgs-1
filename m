From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: configurable package and extraPackages
Date: Tue, 26 Dec 2023 19:24:55 +0000
Message-ID: <276525.c1869731618@nixpkgs.nixlore.dev>
In-Reply-To: <276525@nixpkgs.nixlore.dev>
References: <276525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276525#issuecomment-1869731618
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a 

      restartTriggers = [ configFile ];

would make sense imo. I don't think anyone expects to change the config and not have the service restart
