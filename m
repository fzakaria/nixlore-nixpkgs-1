From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: improve prepending and appending derivation arguments in bash code
Date: Mon, 18 Nov 2024 18:46:55 +0000
Message-ID: <357052.c2483846826@nixpkgs.nixlore.dev>
In-Reply-To: <357052@nixpkgs.nixlore.dev>
References: <357052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357052#issuecomment-2483846826
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, something that was pointed out to me is that `placeholder` doesn’t work nicely inside a development shell. (Not saying this is blocking or anything, just worth considering – and ideally something we would fix somehow at another layer.)
