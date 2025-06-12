From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langchain-google-genai: init at 2.1.5
Date: Thu, 12 Jun 2025 17:50:43 +0000
Message-ID: <416029.c2967723905@nixpkgs.nixlore.dev>
In-Reply-To: <416029@nixpkgs.nixlore.dev>
References: <416029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416029#issuecomment-2967723905
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To explain my request:

`nix-update-script` reads a small-ish number of tags before matching. `gitUpdater` grabs and filters tags until it finds something. Updates in busy repos such as langchain can get buried behind newer updates. (In this case, with only two components, it's unlikely to be a problem, but I'm standardizing langchain/langgraph on `gitUpdater`, see #415983.)
