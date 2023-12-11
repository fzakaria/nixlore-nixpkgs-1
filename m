From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logseq-webapp: init; logseq-webapp: init at 0.10.3
Date: Mon, 11 Dec 2023 15:33:55 +0000
Message-ID: <273532.c1850319543@nixpkgs.nixlore.dev>
In-Reply-To: <273532@nixpkgs.nixlore.dev>
References: <273532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273532#issuecomment-1850319543
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the difference / improvement compared to [logseq](https://search.nixos.org/packages?channel=unstable&show=logseq&from=0&size=50&sort=relevance&type=packages&query=logseq) or using the [Docker image](https://github.com/logseq/logseq/pkgs/container/logseq-webapp)?

As far as I can tell the logseq package is the electron desktop app. I want to package the web version build from source. Also a service could be added: services.logseq-web.enable = true;
