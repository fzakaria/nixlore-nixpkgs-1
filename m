From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Fix check on darwin with CGO_ENABLED=0
Date: Sun, 08 Dec 2024 08:48:16 +0000
Message-ID: <363041.c2525544256@nixpkgs.nixlore.dev>
In-Reply-To: <363041@nixpkgs.nixlore.dev>
References: <363041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363041#issuecomment-2525544256
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/derailed/k9s/issues/780#issuecomment-1367958064:

> change build tags from -tags netgo to -tags netcgo worked to me on linux. thanks @ ggermis

https://github.com/NixOS/nixpkgs/pull/329114/files changed from go to cgo.

https://github.com/derailed/k9s/issues/780#issuecomment-2346855949:

> no CGO necessary anymore: [golang.org/cl/446178](https://golang.org/cl/446178)

(however, the referenced change is merged in 2022)
