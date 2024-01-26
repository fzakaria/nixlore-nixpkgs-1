From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fit-trackee: 0.7.22 -> 0.7.29
Date: Fri, 26 Jan 2024 21:05:03 +0000
Message-ID: <284053.c1912694943@nixpkgs.nixlore.dev>
In-Reply-To: <284053@nixpkgs.nixlore.dev>
References: <284053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284053#issuecomment-1912694943
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it comes through the dependency on `flask-migrate`.

Relying on transitive dependencies is a bad practice.
