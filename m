From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.8.4
Date: Wed, 08 May 2024 19:26:54 +0000
Message-ID: <302137.c2101278268@nixpkgs.nixlore.dev>
In-Reply-To: <302137@nixpkgs.nixlore.dev>
References: <302137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302137#issuecomment-2101278268
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By my experience, GDAL tests are more likely to fail under heavy load - build machine is low on resources or too many packages built in parallel (like on Hydra).

What kind of machine do you have @Chwiggy  ?
