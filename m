From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password unable to build
Date: Mon, 23 Sep 2024 15:59:40 +0000
Message-ID: <341801.c2368722097@nixpkgs.nixlore.dev>
In-Reply-To: <341801@nixpkgs.nixlore.dev>
References: <341801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341801#issuecomment-2368722097
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debugging this, I've found that the unbound variable is here:

https://github.com/NixOS/nixpkgs/blob/9b9ca77050e3cff7a6c6b1210d3f1a3b5488070b/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L182

Blame shows @pwaller worked on this. Any chance of an assist? As I don't understand what is happening :)
