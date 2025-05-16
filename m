From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird: Calendar does not work
Date: Fri, 16 May 2025 13:35:29 +0000
Message-ID: <407300.c2886748868@nixpkgs.nixlore.dev>
In-Reply-To: <407300@nixpkgs.nixlore.dev>
References: <407300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407300#issuecomment-2886748868
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be exactly a repeat of https://github.com/NixOS/nixpkgs/pull/242970#issuecomment-1631948560.

Seems to be this upstream issue saying that we need to use their ICU: https://bugzilla.mozilla.org/show_bug.cgi?id=1843007
