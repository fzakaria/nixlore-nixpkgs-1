From: "AhuracMusic" <AhuracMusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-pulse gets killed whenever something tries to use it
Date: Wed, 06 Nov 2024 17:04:40 +0000
Message-ID: <334140.c2460325574@nixpkgs.nixlore.dev>
In-Reply-To: <334140@nixpkgs.nixlore.dev>
References: <334140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334140#issuecomment-2460325574
X-GitHub-Login: AhuracMusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping this to share a fix. For some reason, enabling `rtkit` worked for me. You already had it enabled at the time so we still don't know why this happens.

```nix
{
  security.rtkit.enable = true;
}
```
