From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-beta.13 -> 1.1.0-rc.15
Date: Fri, 03 Nov 2023 15:29:40 +0000
Message-ID: <264658.c1792652582@nixpkgs.nixlore.dev>
In-Reply-To: <264658@nixpkgs.nixlore.dev>
References: <264658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264658#issuecomment-1792652582
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some hardening option on the systemd unit interferes with test runs on ofborg infra. This is not news, has happened on every update to kanidm before this one as well.

I suspect it is `TemporaryFilesystem`.
