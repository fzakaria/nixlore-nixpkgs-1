From: "ribru17" <ribru17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.22.6 -> 0.23.0
Date: Mon, 16 Sep 2024 15:38:52 +0000
Message-ID: <337867.c2353267797@nixpkgs.nixlore.dev>
In-Reply-To: <337867@nixpkgs.nixlore.dev>
References: <337867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337867#issuecomment-2353267797
X-GitHub-Login: ribru17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is unrelated; the phpinspect package now fails due to 404 in the download link (https://elpa.gnu.org/devel/phpinspect-0.0.20240819.94625.tar, should be https://elpa.gnu.org/devel/phpinspect-2.1.0.0.20240914.170959.tar). So I think those failures are unrelated (probably depend on this package)? Just in case I will regenerate the grammars, even though I think that those failures are not affected by this bump
