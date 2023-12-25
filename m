From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitea cannot amend top-level ini values
Date: Mon, 25 Dec 2023 10:35:03 +0000
Message-ID: <276577.c1868918018@nixpkgs.nixlore.dev>
In-Reply-To: <276577@nixpkgs.nixlore.dev>
References: <276577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276577#issuecomment-1868918018
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does work to enable the feature, but the header keys and how they are understood by gitea are not.

I'm sorry, but I don't understand.
The entire section in the upstream documentation reads to me as if all of these keys need to be placed below `[service]`. Is that wrong?

Please show me the final config you'd expect to get.
