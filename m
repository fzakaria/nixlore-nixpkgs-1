From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deps: remove
Date: Wed, 10 Apr 2024 05:58:01 +0000
Message-ID: <302970.c2046592104@nixpkgs.nixlore.dev>
In-Reply-To: <302970@nixpkgs.nixlore.dev>
References: <302970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302970#issuecomment-2046592104
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It rather seems that the github account was taken over by some 3rd party

![image](https://github.com/NixOS/nixpkgs/assets/427866/746c77fb-642b-4de7-b214-9f82e05a9ab3)

(or was that there before?)

I think we should definitively remove it, because if there was indeed a takeover and the third party (re-)publishes the repository with malicious code, we might have a _real_ issue if we (auto) update the package with that malicious code.

Lets remove it.
