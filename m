From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitea cannot amend top-level ini values
Date: Mon, 25 Dec 2023 10:52:56 +0000
Message-ID: <276577.c1868925642@nixpkgs.nixlore.dev>
In-Reply-To: <276577@nixpkgs.nixlore.dev>
References: <276577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276577#issuecomment-1868925642
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upon reflection of the link I just found, it looks like these actually belong under `security`:

https://github.com/go-gitea/gitea/blob/main/custom/conf/app.example.ini#L446-L449

they really should update their docs.
