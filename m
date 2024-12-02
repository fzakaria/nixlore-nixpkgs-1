From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwayland: propagate wayland
Date: Mon, 02 Dec 2024 01:43:31 +0000
Message-ID: <359559.c2510391921@nixpkgs.nixlore.dev>
In-Reply-To: <359559@nixpkgs.nixlore.dev>
References: <359559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359559#issuecomment-2510391921
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although looking at staging, qtwayland still propagates qtdeclarative. It could be only any of those three:
1. QtQuickWidgets is not accessible by the build
2. QtWaylandCompositor is not accessible by the build
3. qtwayland is built without wayland_compositor_quick feature
