From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] rbw: 1.10.1 -> 1.10.2
Date: Thu, 06 Jun 2024 08:38:26 +0000
Message-ID: <313591.c2151724011@nixpkgs.nixlore.dev>
In-Reply-To: <313591@nixpkgs.nixlore.dev>
References: <313591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313591#issuecomment-2151724011
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've cherry-picked all the related commits. Note that this doesn't change the major version, only the minor one. I've also added the commit for using rust 1.76 separately, as it isn't needed on master.
