From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridcoin-research: add package options for `withGui` `withQrencode` `withUpnp`, and enable `doCheck`
Date: Fri, 25 Apr 2025 00:54:46 +0000
Message-ID: <386599.c2829148949@nixpkgs.nixlore.dev>
In-Reply-To: <386599@nixpkgs.nixlore.dev>
References: <386599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386599#issuecomment-2829148949
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've corrected the duplicate `qrencode` and guarded the `qrencode` build flag with the package optional.
