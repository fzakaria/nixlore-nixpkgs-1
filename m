From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: fix mingw regression
Date: Thu, 29 Feb 2024 17:28:33 +0000
Message-ID: <292137.c1971620178@nixpkgs.nixlore.dev>
In-Reply-To: <292137@nixpkgs.nixlore.dev>
References: <292137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292137#issuecomment-1971620178
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if this questioning is frustrating but I am still not 100% sure what I am supposed to be doing. Are you saying look for a patch file they have posted and do something like fetchpatch? Are you saying to create my own patch file that more closely follows the fix they made `#define mkdir(name,mode) _mkdir(name)`?
