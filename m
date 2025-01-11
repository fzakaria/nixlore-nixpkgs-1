From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-source: copy node_headers.tar to new 'header' output
Date: Sat, 11 Jan 2025 17:32:08 +0000
Message-ID: <371189.c2585351097@nixpkgs.nixlore.dev>
In-Reply-To: <371189@nixpkgs.nixlore.dev>
References: <371189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371189#issuecomment-2585351097
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, maybe one more thing, for the future:

Please add the explanation for the change that you put into the opening PR comment also in your commit message.

This makes it clearer when browsing git log, both locally and on GitHub, but especially locally, without having to look up which PR a given commit is associated with.

Well and we had cases in the past where pull requests became inaccessible, essentially deleted.

This is also part of our contributing guidelines (though I get that they are very lengthy): https://github.com/NixOS/nixpkgs/blob/1e1709d6a59283b8e89692bcaf0e7115557a14cb/CONTRIBUTING.md#writing-good-commit-messages

Thanks!
