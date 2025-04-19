From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: init at v0.3.0
Date: Sat, 19 Apr 2025 23:47:45 +0000
Message-ID: <399316.r2780111221@nixpkgs.nixlore.dev>
In-Reply-To: <399316@nixpkgs.nixlore.dev>
References: <399316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399316#pullrequestreview-2780111221
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason the version outlined is 0.2.1, although in the upstream repo I do not see any tag nor release with that version
> edit:
> The version is defined in the Cargo.toml file: https://github.com/bahdotsh/wrkflw/blob/fb65b6765439f1048d37f935d8527d419377a621/Cargo.toml#L3

this package should probably be versioned as `0.2.1-unstable-2025-04-14` then

> the issue can be related with the changes that @awwpotato request...

sorry abt that, doesn't make any since to versionCheck a program without a version 

> You can check all this in the changes he requested as `resolved`.

*she
