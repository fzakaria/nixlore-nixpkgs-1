From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: beets
Date: Thu, 02 Jan 2025 13:27:40 +0000
Message-ID: <370204.c2567775579@nixpkgs.nixlore.dev>
In-Reply-To: <370204@nixpkgs.nixlore.dev>
References: <370204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370204#issuecomment-2567775579
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@austinbutler already reported this failure upstream:

- https://github.com/beetbox/beets/issues/5575#issuecomment-2567195477

I think we can simply disable this test with a Nix comment to that comment. Would you like to open a PR?
