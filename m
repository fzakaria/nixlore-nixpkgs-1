From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: package from source
Date: Mon, 09 Sep 2024 19:06:29 +0000
Message-ID: <340829.c2338876273@nixpkgs.nixlore.dev>
In-Reply-To: <340829@nixpkgs.nixlore.dev>
References: <340829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340829#issuecomment-2338876273
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and to say the least I don't have much experience in nodejs and electron packaging stuff ...

Sometimes it's painful to package node + electron stuff because of the prebuilt binaries being fetched by npm.
Here, I was lucky that someone had packaged `grpc-tools` separately.
