From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel update to 6.6.0 breaks CIFS/SMB mounting for DNS-based share addresses
Date: Mon, 20 Nov 2023 17:45:16 +0000
Message-ID: <265521.c1819533213@nixpkgs.nixlore.dev>
In-Reply-To: <265521@nixpkgs.nixlore.dev>
References: <265521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265521#issuecomment-1819533213
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have had some fix cached somehow because when I test now with 6.6.1 on a clean instance I still experience the error. Apologies for the confusion.

```
nixpkgs": {
      "locked": {
        "lastModified": 1700204040,
        "narHash": "sha256-xSVcS5HBYnD3LTer7Y2K8ZQCDCXMa3QUD1MzRjHzuhI=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "c757e9bd77b16ca2e03c89bf8bc9ecb28e0c06ad",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
```
