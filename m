From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overview of the Apple source releases bump
Date: Tue, 12 Dec 2023 04:56:59 +0000
Message-ID: <273425.c1851301366@nixpkgs.nixlore.dev>
In-Reply-To: <273425@nixpkgs.nixlore.dev>
References: <273425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273425#issuecomment-1851301366
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking ahead to after https://github.com/NixOS/nixpkgs/pull/229210 lands, is it possible the source selection stuff could be usable by other SDKs to pull in source-based components appropriate to their versions?

> Apple's source releases are only guaranteed to be compatible when they are part of a system release.

Is that limited to the SDK or all source releases? I had most of adv_cmds-213 building with the 10.12 SDK (which I need to pick back up). How would that fit into this picture?
