From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsv: enable all features, qsvlite: init
Date: Fri, 23 May 2025 18:50:31 +0000
Message-ID: <407590.c2905479207@nixpkgs.nixlore.dev>
In-Reply-To: <407590@nixpkgs.nixlore.dev>
References: <407590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407590#issuecomment-2905479207
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the `lite` variant:
```
# with all features
% ls -lh /nix/store/xgvafi2hc7zi3jva8hwgaf1k6cf37b0b-qsv-4.0.0/bin
total 53M
-r-xr-xr-x 1 root root 107M Jan  1  1970 qsv
# lite
% ls -lh /nix/store/2b55ahggkjqiniqw5c2jp6kmiyk784bn-qsvlite-4.0.0/bin
total 9.4M
-r-xr-xr-x 1 root root 17M Jan  1  1970 qsvlite
```
