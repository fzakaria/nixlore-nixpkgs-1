From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Tue, 29 Apr 2025 20:54:46 +0000
Message-ID: <389779.c2840222356@nixpkgs.nixlore.dev>
In-Reply-To: <389779@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#issuecomment-2840222356
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a program or a library? If it's only used as a program as shown in https://github.com/3b1b/manim/?tab=readme-ov-file#using-manim , it should be packaged under `pkgs/by-name` with `buildPythonApplication`, otherwise LGTM.
