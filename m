From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] leftwm-theme: init at 0.1.2, leftwm-config: init at a9f2f21ece3a01d6c36610295ae3163644d3f99e
Date: Thu, 06 Jun 2024 17:12:11 +0000
Message-ID: <317279.rc1629928265@nixpkgs.nixlore.dev>
In-Reply-To: <317279.rc1629818257@nixpkgs.nixlore.dev>
References: <317279@nixpkgs.nixlore.dev> <317279.rc1629818257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317279#discussion_r1629928265
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leftwm-config/0001-rm-unstable-is-some-with-feature.patch b/pkgs/by-name/le/leftwm-config/0001-rm-unstable-is-some-with-feature.patch
> @@ -0,0 +1,93 @@
> +diff --git a/src/main.rs b/src/main.rs

Oh! It was part of the original commits I've based my work upon. The patch seemed needed at the time, but I disabled it whilst keeping it as it seemed to run without, then lost track of it. Will be removed!
