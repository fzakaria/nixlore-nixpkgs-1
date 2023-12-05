From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.5.6 -> 2.6.1
Date: Tue, 05 Dec 2023 09:29:53 +0000
Message-ID: <271463.c1840371820@nixpkgs.nixlore.dev>
In-Reply-To: <271463@nixpkgs.nixlore.dev>
References: <271463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271463#issuecomment-1840371820
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PDAL/PDAL/issues/4273 is now fixed in https://github.com/PDAL/PDAL/pull/4267 , but patch doesn't work without applying previous upstream commits containing other fixes. I suggest to wait for PDAL 2.6.2 which will contain all fixes.
