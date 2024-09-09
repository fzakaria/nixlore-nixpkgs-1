From: "xamino" <xamino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: olivetin
Date: Mon, 09 Sep 2024 21:47:14 +0000
Message-ID: <340869.c2339212463@nixpkgs.nixlore.dev>
In-Reply-To: <340869@nixpkgs.nixlore.dev>
References: <340869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340869#issuecomment-2339212463
X-GitHub-Login: xamino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue template doesn't allow for comments, so I'll put it here:
* This service by default should NOT be exposed publicly (firewall etc) – otherwise anyone could run the commands
* You can create this using oci-containers, but it blocks a lot of functionality, such as restarting systemd services etc (since that will execute inside the container instead of on the host)
