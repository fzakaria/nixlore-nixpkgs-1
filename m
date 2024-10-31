From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: fix license generation
Date: Thu, 31 Oct 2024 17:55:13 +0000
Message-ID: <352654.rc1824919782@nixpkgs.nixlore.dev>
In-Reply-To: <352654.rc1824879776@nixpkgs.nixlore.dev>
References: <352654@nixpkgs.nixlore.dev> <352654.rc1824879776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352654#discussion_r1824919782
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/0001-generate-licenses.patch b/pkgs/by-name/ze/zed-editor/0001-generate-licenses.patch
> @@ -14,4 +14,8 @@ index 43b2f5c458..c740a3afa2 100755
>  -fi

(as to why this line is removed at all: it disables checking for a precise version of cargo-about so we can use the one provided in nixpkgs)
