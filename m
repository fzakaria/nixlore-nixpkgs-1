From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc: Unclear how to enable numa support
Date: Tue, 30 Dec 2025 11:24:14 +0000
Message-ID: <414559.c3699070342@nixpkgs.nixlore.dev>
In-Reply-To: <414559@nixpkgs.nixlore.dev>
References: <414559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414559#issuecomment-3699070342
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of the PR linked above, we have an `enableNuma` parameter which is on by default (if supported). Feel free to reopen if there are any additional issues.
