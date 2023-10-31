From: "I-Want-ToBelieve" <I-Want-ToBelieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: v2ray-core
Date: Tue, 31 Oct 2023 00:51:15 +0000
Message-ID: <263528.c1786265766@nixpkgs.nixlore.dev>
In-Reply-To: <263528@nixpkgs.nixlore.dev>
References: <263528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263528#issuecomment-1786265766
X-GitHub-Login: I-Want-ToBelieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```fish
gh repo fork NixOS/nixpkgs --clone
cd nixpkgs
gh repo set-default NixOS/nixpkgs
gh pr checkout 262647
git push origin
```
```nix
{
  inputs = {
        nixpkgs.url = "github:I-Want-ToBelieve/nixpkgs/auto-update/v2ray";
  };
}
```
