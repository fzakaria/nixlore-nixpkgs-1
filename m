From: "cfergeau" <cfergeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vfkit
Date: Tue, 23 Apr 2024 13:56:37 +0000
Message-ID: <306179.c2072389209@nixpkgs.nixlore.dev>
In-Reply-To: <306179@nixpkgs.nixlore.dev>
References: <306179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306179#issuecomment-2072389209
X-GitHub-Login: cfergeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is (apparently) required by Podman 5.0.x and Darwin. See: #305868

I can confirm this is required by podman 5 on macOS in order to start the virtual machine `podman machine` uses to run containers
