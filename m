From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: docs (aarch64-darwin, sandbox issue)
Date: Fri, 12 Jul 2024 20:27:24 +0000
Message-ID: <326380.c2226307037@nixpkgs.nixlore.dev>
In-Reply-To: <326380@nixpkgs.nixlore.dev>
References: <326380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326380#issuecomment-2226307037
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think I might have sorted it out

[my zip error](https://gist.github.com/n8henrie/2eaf4776c6f0acfa8319fc6670f7d57d#file-gistfile0-txt-L219) (permission denied) kind of looks like a sandbox error, so sure enough `--option sandbox false` allows me to build the docs.
