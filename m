From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luakit: 2.3.3 -> 2.4.0, add maintainer
Date: Thu, 20 Feb 2025 16:15:17 +0000
Message-ID: <383092.c2671977005@nixpkgs.nixlore.dev>
In-Reply-To: <383092@nixpkgs.nixlore.dev>
References: <383092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383092#issuecomment-2671977005
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~also TODO, this is a breaking change, needs release note.~~

> The default WebKit data and cache subdirectories are now used. If you use any website which uses IndexedDB or local storage and wish to retain the saved information, you will need to manually move the corresponding directories to their new locations. Specifically, the mapping is as follows:
`$XDG_DATA_HOME/luakit/local_storage` -> `$XDG_DATA_HOME/luakit/localstorage`
`$XDG_DATA_HOME/luakit/indexeddb` -> `$XDG_DATA_HOME/luakit/databases/indexeddb`

Done.
