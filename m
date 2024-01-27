From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Contrib/0/rfc169 proof/out
Date: Sat, 27 Jan 2024 00:50:44 +0000
Message-ID: <284107.c1912879666@nixpkgs.nixlore.dev>
In-Reply-To: <284107@nixpkgs.nixlore.dev>
References: <284107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284107#issuecomment-1912879666
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some compraison of evaluation time. As far as `time` concerned, I can't see any difference, but stats for `nix-instantiate -A cmus` say:

```
-  "nrFunctionCalls": 640435,
+  "nrFunctionCalls": 648806,
```

which means 1.3% more function calls. If I evaluate something big, but without anything renamed, like `emacs`, I get following:

```
-  "nrFunctionCalls": 451758,
+  "nrFunctionCalls": 457842,
```

which is also 1.3% more function calls.
