From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove linuxPackages.zfs alias
Date: Fri, 24 Jan 2025 23:48:46 +0000
Message-ID: <376115.c2613608202@nixpkgs.nixlore.dev>
In-Reply-To: <376115@nixpkgs.nixlore.dev>
References: <376115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376115#issuecomment-2613608202
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it’s fine to keep maintaining the ZFS LTS branch. Historically it hasn’t been much effort since it gets fewer updates, and, as said, upstream supports it. Some folks may also be more risk averse and want to do more testing of the newer version before switching, without having to be fully-blocked on nixpkgs updates or maintain out-of-tree.

I suppose the point of the question, though, is whether we think that `linuxPackages.zfs` will come back as the only attr. Given the above, I don’t think so.
