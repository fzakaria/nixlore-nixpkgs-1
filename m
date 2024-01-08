From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert:3.95 -> 3.96.1
Date: Mon, 08 Jan 2024 14:59:21 +0000
Message-ID: <279572.c1881175892@nixpkgs.nixlore.dev>
In-Reply-To: <279572@nixpkgs.nixlore.dev>
References: <279572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279572#issuecomment-1881175892
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since cacert is a mass rebuild, we only update it when the contents actually change, which they didn't for nss 3.96 or 3.96.1 AFAICT.
