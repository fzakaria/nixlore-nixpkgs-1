From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: eslint
Date: Fri, 06 Sep 2024 09:31:03 +0000
Message-ID: <339301.c2333652915@nixpkgs.nixlore.dev>
In-Reply-To: <339301@nixpkgs.nixlore.dev>
References: <339301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339301#issuecomment-2333652915
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need to add a package-lock.json for darwin-arm64? can you do
```
npm install --package-lock-only
```
and pastebin the generated package-lock.json file
