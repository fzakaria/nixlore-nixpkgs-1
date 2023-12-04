From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvim: only wrap rc if not empty
Date: Mon, 04 Dec 2023 23:27:08 +0000
Message-ID: <271907.c1839716207@nixpkgs.nixlore.dev>
In-Reply-To: <271907@nixpkgs.nixlore.dev>
References: <271907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271907#issuecomment-1839716207
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi,

thanks for contribution. You can already control the value of wrapRc using wrapNeovimUnstable directly as is done in home-manager for example. Changing the default is a breaking change and if you check out vim issues and PR you will see that there are some breaking changes lining up. If that's ok with you I prefer to do this breaking change in my PRs because there are many things to take into account, it will need some discussion and doc.
