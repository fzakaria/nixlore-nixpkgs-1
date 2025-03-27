From: "wjjunyor" <wjjunyor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useACMEHost support for kanidm service module
Date: Thu, 27 Mar 2025 00:11:55 +0000
Message-ID: <326206.c2756041232@nixpkgs.nixlore.dev>
In-Reply-To: <326206@nixpkgs.nixlore.dev>
References: <326206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326206#issuecomment-2756041232
X-GitHub-Login: wjjunyor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far I know, the acme implementation is not built inside the Kanidm module. 

Take a look on the iam and the acme modules in this conf:  https://github.com/WCBRpar/systems/blob/main/modules/iam/default.nix
