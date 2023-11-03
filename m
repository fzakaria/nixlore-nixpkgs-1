From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: fix static paths when not using dynamic parts
Date: Fri, 03 Nov 2023 11:19:12 +0000
Message-ID: <264849.c1792264126@nixpkgs.nixlore.dev>
In-Reply-To: <264849@nixpkgs.nixlore.dev>
References: <264849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264849#issuecomment-1792264126
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm leaning towards robryks fix due to the lower complexity in terms of code paths. My domain knowledge may be lacking, but could the added tests from both PRs be merged?
