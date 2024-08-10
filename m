From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: 2.10.38 -> 2.99.10
Date: Sat, 10 Aug 2024 23:34:01 +0000
Message-ID: <333800.r2231716145@nixpkgs.nixlore.dev>
In-Reply-To: <333800@nixpkgs.nixlore.dev>
References: <333800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333800#pullrequestreview-2231716145
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current problem is 

```
Error: GIMP configuration failed.
       
 - Error: missing dependency babl >= 0.1.74

```

although babl (~ 0.1.100) is part of the buildDeps..
