From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Fri, 29 Dec 2023 02:48:27 +0000
Message-ID: <267983.c1871689670@nixpkgs.nixlore.dev>
In-Reply-To: <267983@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#issuecomment-1871689670
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added shutdown.target dependencies to the sysinit services to be aligned with https://github.com/NixOS/nixpkgs/pull/271326 and converted the nextcloud service to tmpfiles.
