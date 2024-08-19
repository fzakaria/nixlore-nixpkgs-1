From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Mon, 19 Aug 2024 15:36:35 +0000
Message-ID: <335666.r2245877681@nixpkgs.nixlore.dev>
In-Reply-To: <335666@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#pullrequestreview-2245877681
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for addressing the shellcheck issues.

I like @tie's suggestion about 

```
if [[ -v checkFlags ]]; then
  concatTo flagsArray checkFlags
else
  appendToVar flagsArray VERBOSE=y
fi
```

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
