From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Mon, 05 Aug 2024 14:20:47 +0000
Message-ID: <324018.c2269199236@nixpkgs.nixlore.dev>
In-Reply-To: <324018@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#issuecomment-2269199236
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest rebase broke on darwin because of https://github.com/NixOS/nixpkgs/issues/332495, but a simple workaround for now is `git revert 3be3946fc39517fd879e7389c5145821904101a9` 

edit: hum, no, other things are broken :(
