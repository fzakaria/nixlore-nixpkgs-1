From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] nettle: point attr to nettle 4.x
Date: Sat, 12 Dec 2026 08:23:54 +0000
Message-ID: <598990.c7648162206@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990#issuecomment-7648162206
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to wait and see what the next nettle release will be. `master` has PQC stuff, but as it stands that might release as 4.1, it might release as 5.0. If the latter happens, we may want the nettle 4 pin still. My plan was to drop the attribute for it once PQC makes it to a release if that is 4.1 and compatible.
