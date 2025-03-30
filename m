From: "TessyJames28" <TessyJames28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: arandr
Date: Sun, 30 Mar 2025 09:21:09 +0000
Message-ID: <383869.c2764468287@nixpkgs.nixlore.dev>
In-Reply-To: <383869@nixpkgs.nixlore.dev>
References: <383869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383869#issuecomment-2764468287
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
`  src = fetchFromGitLab {
     owner = "arandr";
     repo = "arandr";
     rev = version;
     hash = "sha256-nQtfOKAnWKsy2DmvtRGJa4+Y9uGgX41BeHpd9m4d9YA=";
  };`
```

I tried the code above and it's still the same result. The timestamp is present too and still used the previous nix store generated, showing nothing changed. I will try decompressing to remove the timestamp and then recompress again and the result.
