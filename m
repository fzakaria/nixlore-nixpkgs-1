From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mass pings be gone, code owners for all
Date: Wed, 09 Oct 2024 22:39:59 +0000
Message-ID: <347610.c2403547726@nixpkgs.nixlore.dev>
In-Reply-To: <347610@nixpkgs.nixlore.dev>
References: <347610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347610#issuecomment-2403547726
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A shame that we don’t get syntax highlighting any more, I wonder if we could name it `CODEOWNERS` outside of `.github` or something to benefit from the nice colouring (and to avoid stepping on GitHub’s namespace)?

Oh damn, that actually works: https://github.com/Infinisil-s-Test-Organization/nixpkgs/blob/master/ci/CODEOWNERS (also, [here's why](https://github.com/github-linguist/linguist/blob/f164d13fa618023ecf2d8f2ed9a6ce5fae731346/lib/linguist/languages.yml#L878-L884)), though it would also complain about users not having write access in the UI, meh :/
