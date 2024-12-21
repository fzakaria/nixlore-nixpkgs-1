From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {itk_5_2, python312Packages.itk}: unbreak by disabling RTK cmake module
Date: Sat, 21 Dec 2024 03:33:29 +0000
Message-ID: <366994.c2557976944@nixpkgs.nixlore.dev>
In-Reply-To: <366994@nixpkgs.nixlore.dev>
References: <366994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366994#issuecomment-2557976944
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it makes sense to hide building rtk(and future modules) behind a function option that is off by default
