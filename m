From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hopper: Fix libxml2 ABI breakage
Date: Mon, 30 Jun 2025 21:07:27 +0000
Message-ID: <420602.c3020737468@nixpkgs.nixlore.dev>
In-Reply-To: <420602@nixpkgs.nixlore.dev>
References: <420602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420602#issuecomment-3020737468
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was also looking into issues similar to this. Is it possible to have the libxml2 package output the `libxml2.so.2` symbolic link for other packages that depend on it?

Of course it's possible, but for purposes of making sure that there actually aren't any apparent issues it should probably not be included by default.
