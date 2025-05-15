From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harbor-cli: 0.0.5 -> 0.0.6
Date: Thu, 15 May 2025 14:16:27 +0000
Message-ID: <406842.r2843874530@nixpkgs.nixlore.dev>
In-Reply-To: <406842@nixpkgs.nixlore.dev>
References: <406842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406842#pullrequestreview-2843874530
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't have an account but I can build and run it locally.

I noticed:

```
[nix-shell:~/.cache/nixpkgs-review/pr-406842]$ harbor version
Version:      0.0.6
Go version:   
Git commit:   
Built:        
OS/Arch:      linux/amd64
```

would be nice if we could make this show something useful. But not sure if it's worth to patch something in an early stage project like this.

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
