From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg: support builtin-baseline without git
Date: Thu, 15 Aug 2024 19:42:41 +0000
Message-ID: <329939.r2241194061@nixpkgs.nixlore.dev>
In-Reply-To: <329939@nixpkgs.nixlore.dev>
References: <329939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329939#pullrequestreview-2241194061
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I just tested this pull request on NixOS 24.05, and it worked. Specifically, I tried running `vcpkg install` with this `package.json` file…

```json
{
  "dependencies": [ "fmt", "zlib" ],
  "builtin-baseline": "101ae1f63a22d262f80a68034a1550da5dfdd05f"
}
```

…and it completed successfully.

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
