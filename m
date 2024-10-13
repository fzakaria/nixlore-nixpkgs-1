From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN3 oauth2: failed to disconnect tunnel
Date: Sun, 13 Oct 2024 19:06:22 +0000
Message-ID: <348274.c2409089521@nixpkgs.nixlore.dev>
In-Reply-To: <348274@nixpkgs.nixlore.dev>
References: <348274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348274#issuecomment-2409089521
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to be able to help, but the error message... is weird. And what's more unfortunate is that Nixpkgs uses `openvpn3` version `v20`, which is quite outdated. The modern version is `v23` with `v24` landing soon-ish?

That makes it a little hard to diagnose what the issue is and if we can fix it. I've looked through the issues and changes between `openvpn3` releases, but I found nothing related. The error message makes me think that the version is just too old to support OAuth, but I can't confirm it.

The PR that bumps the version is: #326623

Sorry for not being of much help!
