From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: unstable-2023-10-06 -> unstable-2024-05-12
Date: Sun, 12 May 2024 16:31:24 +0000
Message-ID: <311087.c2106307888@nixpkgs.nixlore.dev>
In-Reply-To: <311087@nixpkgs.nixlore.dev>
References: <311087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311087#issuecomment-2106307888
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> like this? (also I'm not sure it works, so I would advice double checking it)

Yes I checked this branch out and tested. To test this yourself, you can set `version`, `rev`, and `hash` to garbage value. And run 
```bash
nix-shell maintainers/scripts/update.nix --argstr package sherlock
```

It would not change anything from your changes though. Since you are already on a latest commit.
The version will be prepended with `0-`, that is fine, according to the convention (https://github.com/NixOS/nixpkgs/pull/234201). Commit that.
