From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.0.29 -> 0.0.30
Date: Mon, 11 Dec 2023 11:08:41 +0000
Message-ID: <273392.c1849853024@nixpkgs.nixlore.dev>
In-Reply-To: <273392@nixpkgs.nixlore.dev>
References: <273392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273392#issuecomment-1849853024
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's happening there?

The Darwin ARM CI infrastructure is especially slow when compared with the rest.
I don't know exactly why, but I suspect it is because the bootstrap is more delicate.
