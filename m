From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Wed, 19 Mar 2025 18:28:28 +0000
Message-ID: <387888.rc2003997011@nixpkgs.nixlore.dev>
In-Reply-To: <387888.patch.80777e3ac8a5@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.patch.80777e3ac8a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r2003997011
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

This change ideally should be a in a separate commit.

First commit should be:
```
maintainers: add izelnakri
```
Second commit is fine as it is:
```
bitbox-bridge: init at 1.6.1
```
