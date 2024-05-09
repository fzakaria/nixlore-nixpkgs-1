From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emilua: 0.7.2 -> 0.7.3, reformat
Date: Thu, 09 May 2024 21:47:48 +0000
Message-ID: <310425.c2103468837@nixpkgs.nixlore.dev>
In-Reply-To: <310425@nixpkgs.nixlore.dev>
References: <310425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310425#issuecomment-2103468837
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Line 87 is no longer required in this new release; this issue was fixed in [this commit](https://gitlab.com/emilua/emilua/-/commit/9a149c194cdb987c19251a83bfba64c804bc9155).
> 
> `(lib.mesonOption "ipc_actor_msg_max_members_number" "40")`

Makes sense! I've removed that line. Locally, it builds and passes tests just fine. Thanks for the feedback!
