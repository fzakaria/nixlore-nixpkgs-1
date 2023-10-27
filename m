From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-graphql: init at 4.3.1
Date: Fri, 27 Oct 2023 12:25:29 +0000
Message-ID: <263641.r1701674142@nixpkgs.nixlore.dev>
In-Reply-To: <263641@nixpkgs.nixlore.dev>
References: <263641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263641#pullrequestreview-1701674142
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually sorry. There is one more thing I just realized.

If I'm not mistaken the first commit on its own wont work because the 2nmd commit of regenerating node2nix files is required.

This means we need to **squash this PR into single commit** to follow the style-guide of nixpkgs.
