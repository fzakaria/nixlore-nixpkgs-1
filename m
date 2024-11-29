From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Rename with nested attr paths
Date: Fri, 29 Nov 2024 23:11:42 +0000
Message-ID: <360121.c2508726226@nixpkgs.nixlore.dev>
In-Reply-To: <360121@nixpkgs.nixlore.dev>
References: <360121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360121#issuecomment-2508726226
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could look into whether using `{ }` as the terminator would make it possible to simply do a variation of mapAttr'ing the recursive call without an explicit branch because that would simply terminate itself as the empty set contains no attributes on which the function could be called.
