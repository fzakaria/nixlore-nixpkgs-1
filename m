From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eigenwallet: init at 2.0.3
Date: Fri, 04 Jul 2025 05:51:08 +0000
Message-ID: <422100.c3034621177@nixpkgs.nixlore.dev>
In-Reply-To: <422100@nixpkgs.nixlore.dev>
References: <422100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422100#issuecomment-3034621177
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why not build from source?

@emaryn Building from source for this package actually requires building the entirety of the monero blockchain source.
On my 40GB PC, it without fail uses up all of my RAM.
