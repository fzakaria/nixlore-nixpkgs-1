From: "frontsideair" <frontsideair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turso-cli: 0.85.3 -> 0.86.3
Date: Wed, 18 Oct 2023 12:50:46 +0000
Message-ID: <261729.c1768386381@nixpkgs.nixlore.dev>
In-Reply-To: <261729@nixpkgs.nixlore.dev>
References: <261729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261729#issuecomment-1768386381
X-GitHub-Login: frontsideair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out this PR and run `nix run .#turso-cli -- db create` with the token env var set, didn't work. Here's the error:
```sh
Error: failed to get groups: Get "https://api.turso.tech/v1/groups": net/http: invalid header field value for "Tursocliversion"
```

List command didn't work either. Hope this is helpful in some way.
