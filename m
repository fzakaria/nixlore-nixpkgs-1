From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfortivpn-webview: init at 1.2.0
Date: Fri, 14 Jun 2024 19:27:05 +0000
Message-ID: <302409.r2119097995@nixpkgs.nixlore.dev>
In-Reply-To: <302409@nixpkgs.nixlore.dev>
References: <302409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302409#pullrequestreview-2119097995
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Edit: Below is incorrect. See: https://github.com/NixOS/rfcs/pull/140, but will keep below for posterity.
<hr />
1. Rename from `package.nix` to `default.nix`
2. You should add the package to `pkgs/top-level/all-packages.nix`, alphabetically.

After these changes, you should be able to build it from the root of the repo with:
```
nix-build -A openfortivpn-webview
```
Once you do - test it out and make sure it works as you expect (perhaps including any version information).

I think that should be everything remaining from my point of view.
