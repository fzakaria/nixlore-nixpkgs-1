From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 25.05 oci-containers.containers: Fails to start containers that use Podman in rootless mode.
Date: Mon, 29 Dec 2025 16:26:30 +0000
Message-ID: <410857.c3696964269@nixpkgs.nixlore.dev>
In-Reply-To: <410857@nixpkgs.nixlore.dev>
References: <410857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410857#issuecomment-3696964269
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just messed around a bit and it seems that turning on Delegate=yes and lingering for `--sdnotify=conmon` is needed nowadays?!
I'm a little bit confused because I know very well that the opposite was the case a year ago (this cost me a lot of patience to figure the correct combinations of settings out and the conmon test I wrote passed back then).

I think we have an answer then. Let me prepare a PR. Testing would be very welcome.
