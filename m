From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Thu, 28 Aug 2025 01:13:50 +0000
Message-ID: <425219.c3230774839@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#issuecomment-3230774839
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@repparw You're building `anki-25.02.5`, the one on current nixpkgs-unstable, not the one that got merged in this PR.

This PR should fix the error you're seeing once it gets to nixpkgs unstable.

As an aside, for long blocks of text like that, you can use a `` html block, like so:
`````
<details>

<summary>A lot of text</summary>

```
stuff
```
</details>
`````

And it will show up like:

A lot of text
```
stuff
```
