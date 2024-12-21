From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.4.4 -> 1.4.5
Date: Sat, 21 Dec 2024 19:07:49 +0000
Message-ID: <367111.c2558208381@nixpkgs.nixlore.dev>
In-Reply-To: <367111@nixpkgs.nixlore.dev>
References: <367111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367111#issuecomment-2558208381
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should modify the secret provisioning package to have a different `pname`.

Good point, but it would require us to have two cargoHashes per version.
