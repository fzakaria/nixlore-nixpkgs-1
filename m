From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapcast: 0.30.0 -> 0.31.0
Date: Mon, 28 Apr 2025 18:24:32 +0000
Message-ID: <378192.c2836116702@nixpkgs.nixlore.dev>
In-Reply-To: <378192@nixpkgs.nixlore.dev>
References: <378192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378192#issuecomment-2836116702
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The optional`controlscript` of the `streamUri` must be located in `[stream] plugin_dir` (configured in `snapserver.conf`, default `/usr/share/snapserver/plug-ins`), can be an absolute or relative path.

Optional, but some functionality will not be available. The module unfortunately requires more work to migrate to the configuration file.
