From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cue: 0.7.1 -> 0.8.0
Date: Wed, 20 Mar 2024 16:42:14 +0000
Message-ID: <290442.c2010026360@nixpkgs.nixlore.dev>
In-Reply-To: <290442@nixpkgs.nixlore.dev>
References: <290442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290442#issuecomment-2010026360
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about adding auto-update to this package?
```
passthru.updateScript = nix-update-script {};
```
