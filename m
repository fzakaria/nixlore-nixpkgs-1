From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.clustershell
Date: Mon, 27 May 2024 19:03:05 +0000
Message-ID: <315146.c2133945717@nixpkgs.nixlore.dev>
In-Reply-To: <315146@nixpkgs.nixlore.dev>
References: <315146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315146#issuecomment-2133945717
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the tests passing in a nix-shell: `nix-shell -A python3Packages.clustershell --run "genericBuild"`. Maybe the issue is related to the Nix build sandbox?
