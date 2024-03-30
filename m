From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sat, 30 Mar 2024 03:51:43 +0000
Message-ID: <294641.c2027900480@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-2027900480
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works great on nvidia + xorg too.

The only issue is that it doesent use nvenc. For that I use this workaround, would be great if you could add it to the service, maybe with a "useCuda" flag: https://github.com/NixOS/nixpkgs/issues/272221#issuecomment-1840482987
