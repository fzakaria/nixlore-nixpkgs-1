From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivyterm: fix hash
Date: Wed, 30 Oct 2024 11:26:02 +0000
Message-ID: <352350.c2446708475@nixpkgs.nixlore.dev>
In-Reply-To: <352350@nixpkgs.nixlore.dev>
References: <352350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352350#issuecomment-2446708475
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have it cached apparently.  But that would mean the FOD is non-deterministic.  I suggest to build `ivyterm.src` in both cases (i.e. find the paths) and find what differs.
