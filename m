From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add device-name-strategy option
Date: Fri, 26 Jul 2024 16:04:54 +0000
Message-ID: <327914.c2253063525@nixpkgs.nixlore.dev>
In-Reply-To: <327914@nixpkgs.nixlore.dev>
References: <327914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327914#issuecomment-2253063525
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR @0z13 and @srhb for the heads up! I think this change is fine, but was just wondering, the default is already `index`.

The description of this PR mentions "Containerd will fail to inject CDI devices if you've been using the uuid naming strategy rather than the default one". I was just wondering: is this fixing a concrete issue that has been identified on NixOS?, or what is the reason for this change?

Just trying to understand what use case we are fixing for the end user that justifies another NixOS option :)
