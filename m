From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nextcloud: Add test for object store
Date: Sat, 09 Mar 2024 16:40:54 +0000
Message-ID: <288323.c1986911106@nixpkgs.nixlore.dev>
In-Reply-To: <288323@nixpkgs.nixlore.dev>
References: <288323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288323#issuecomment-1986911106
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd probably suggest to try creating it via minio then and ensuring that it actually exists before using it with Nextcloud. That way we have a well-defined state before Nextcloud interacts with it in the test in general (and for now we know if that feature actually works).

Another thing I could imagine is that the Nextcloud access token has insufficient rights.
