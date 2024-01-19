From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't add paths to XDG_DATA_DIRS before /run/current-system/sw/share
Date: Fri, 19 Jan 2024 19:18:24 +0000
Message-ID: <282076.c1900974088@nixpkgs.nixlore.dev>
In-Reply-To: <282076@nixpkgs.nixlore.dev>
References: <282076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282076#issuecomment-1900974088
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the first entry in `$XDG_DATA_DIRS` is supposed to be the most "important", it seems naive for `platformdirs` to only consider the first one. I think the library supports returning the entire list, so it would probably be best to retrieve and try all entries in your application.
