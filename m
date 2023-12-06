From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd functions changed or broken running networkd and NixOS 23.11
Date: Wed, 06 Dec 2023 14:08:08 +0000
Message-ID: <272426.c1842960436@nixpkgs.nixlore.dev>
In-Reply-To: <272426@nixpkgs.nixlore.dev>
References: <272426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272426#issuecomment-1842960436
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd don't really want to support nscd either - see the discussion in https://github.com/systemd/systemd/pull/28110#issuecomment-1602474691 for example.

I don't see upstream helping much regarding this. They might accept a patch fixing the issue, but it'd be on us to develop it.
