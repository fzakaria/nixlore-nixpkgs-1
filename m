From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add `types.pathWith`
Date: Mon, 17 Feb 2025 02:56:18 +0000
Message-ID: <373287.c2661845564@nixpkgs.nixlore.dev>
In-Reply-To: <373287@nixpkgs.nixlore.dev>
References: <373287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373287#issuecomment-2661845564
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good to me. Thanks for the improvements.

The error in case of `inStore = false, value = ./some/path` is sitll a little confusing. But that should be fixed in the module system by improving type error handling in a different PR.
