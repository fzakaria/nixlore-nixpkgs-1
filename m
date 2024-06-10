From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-plz: init at 0.3.72
Date: Mon, 10 Jun 2024 13:53:24 +0000
Message-ID: <304735.c2158441679@nixpkgs.nixlore.dev>
In-Reply-To: <304735@nixpkgs.nixlore.dev>
References: <304735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304735#issuecomment-2158441679
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a hash instability on darwin. Consider setting `meta.broken = stdenv.isDarwin`
