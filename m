From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: teach to override devNodes per pool
Date: Thu, 31 Oct 2024 13:06:36 +0000
Message-ID: <352393.c2449800931@nixpkgs.nixlore.dev>
In-Reply-To: <352393@nixpkgs.nixlore.dev>
References: <352393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352393#issuecomment-2449800931
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I can do that, may take a bit. It may be tricky to contrive a scenario where import would fail with wrong import names, though… :thinking: 

I also pushed an update to devNodes docs, since it isn’t super-clear what *exactly* it does independent of this change.
