From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow disabling zfs `devNodes` (i.e. disabling the `-d` flag during `zpool import`)
Date: Tue, 03 Mar 2026 21:41:03 +0000
Message-ID: <364159.c3993712061@nixpkgs.nixlore.dev>
In-Reply-To: <364159@nixpkgs.nixlore.dev>
References: <364159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364159#issuecomment-3993712061
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`devNodes` really should be an array so that no paths or multiple paths can be provided (e.g. for prioritizing multipath nodes over regular nodes).
