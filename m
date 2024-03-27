From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubpm: 1.7.3 -> 1.10.0
Date: Wed, 27 Mar 2024 09:10:29 +0000
Message-ID: <299440.rc1540716771@nixpkgs.nixlore.dev>
In-Reply-To: <299440.rc1540699241@nixpkgs.nixlore.dev>
References: <299440@nixpkgs.nixlore.dev> <299440.rc1540699241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299440#discussion_r1540716771
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ubpm/install.patch b/pkgs/applications/misc/ubpm/install.patch
> @@ -0,0 +1,34 @@
> +diff --git a/sources/mainapp/mainapp.pro b/sources/mainapp/mainapp.pro

Could be, but I'm not an expert in qmake, so I'm not sure how to properly fix it.
