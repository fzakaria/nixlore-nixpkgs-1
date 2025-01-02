From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx is not runnable
Date: Thu, 02 Jan 2025 14:04:43 +0000
Message-ID: <370233.c2567825393@nixpkgs.nixlore.dev>
In-Reply-To: <370233@nixpkgs.nixlore.dev>
References: <370233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370233#issuecomment-2567825393
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paperless is meant to be run as a system service.
For NixOS, see [`services.paperless`](https://search.nixos.org/options?channel=unstable&show=services.paperless.enable&from=0&size=30&sort=relevance&type=packages&query=paperless+enable).
