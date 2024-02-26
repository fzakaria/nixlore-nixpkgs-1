From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Mon, 26 Feb 2024 01:29:25 +0000
Message-ID: <290731.c1963164520@nixpkgs.nixlore.dev>
In-Reply-To: <290731@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#issuecomment-1963164520
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imadnyc Thanks for creating the PR.

When trying it out locally I noticed there is a newer version of the binary available (the terminal gives a notification).

Should suffice to make these changes:

```
version = "0.2024.02.20.08.01.stable_02";
```

```
hash = "sha256-u3VZ2l2ec8UHzt4tOJgnn98HiASSWJAQwBRdoaR/aO4=";
```
