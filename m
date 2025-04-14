From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.26.2 -> 2.27.0
Date: Mon, 14 Apr 2025 15:05:20 +0000
Message-ID: <397716.r2764684743@nixpkgs.nixlore.dev>
In-Reply-To: <397716@nixpkgs.nixlore.dev>
References: <397716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397716#pullrequestreview-2764684743
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran nixos test manually

```
nix-build -A geoserver.tests; echo $status

/nix/store/r3ymzjj09rnx261zlp0fyxvvgf281skb-vm-test-run-geoserver
0
```

Reviewed-by: imincik <imincik@users.noreply.github.com>
