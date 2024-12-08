From: "mevatron" <mevatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bk7231tools: init at 2.0.2
Date: Sun, 08 Dec 2024 21:45:24 +0000
Message-ID: <363371.c2526396629@nixpkgs.nixlore.dev>
In-Reply-To: <363371@nixpkgs.nixlore.dev>
References: <363371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363371#issuecomment-2526396629
X-GitHub-Login: mevatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like to package the https://github.com/libretiny-eu/ltchiptool project, which depends on `py-datastruct` 1.x as well as the `bk7231tools`. Should I split the `py-datastruct` derivation into its own separate package? Also, since `bk7231tools` has both CLI and package functionality how is that usually handled?
