From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape-extensions.inkstitch: fix editor opening
Date: Thu, 19 Dec 2024 18:25:22 +0000
Message-ID: <366606.c2555506499@nixpkgs.nixlore.dev>
In-Reply-To: <366606@nixpkgs.nixlore.dev>
References: <366606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366606#issuecomment-2555506499
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

depends on https://github.com/NixOS/nixpkgs/pull/366537, otherwise plugin will not be loaded at all in `inkscape-with-extensions` pkg
