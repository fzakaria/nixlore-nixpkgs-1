From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6packages.qtwayland: Update wayland.xml to version 1.23.0
Date: Wed, 28 Aug 2024 18:13:03 +0000
Message-ID: <337913.c2315978518@nixpkgs.nixlore.dev>
In-Reply-To: <337913@nixpkgs.nixlore.dev>
References: <337913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337913#issuecomment-2315978518
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In fact, the clients using qtwayland were not affected, only the wayland compositor written by qtwayland had a serious bug
> At present, nixpkgs probably don`t have any compositor using qtwayland，But the official [example of qtwayland](https://github.com/qt/qtwayland/tree/dev/examples/wayland/minimal-qml) can reproduce this bug

But isn't the example a client?
