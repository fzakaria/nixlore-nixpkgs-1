From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Wed, 09 Apr 2025 22:09:38 +0000
Message-ID: <383648.c2791095443@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#issuecomment-2791095443
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I had to:
1. fix a FOD hash that needed updating.
2. force cache break in my browser (something I seem to need to do from time to time wiht openvscode-server generally)

But it seems to work. I was able to install an extension that needed a newer version, etc.

```
○  qrkxrwvv cole.mickens@gmail.com 2025-04-09 17:26:01 cmpkgs git_head() 0a6e1363
│  openvscode: hack fixup maybe
│  diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
│  index 0684703b6b..5a98f7f7de 100644
│  --- a/pkgs/servers/openvscode-server/default.nix
│  +++ b/pkgs/servers/openvscode-server/default.nix
│  @@ -57,7 +57,7 @@
│           inherit (finalAttrs) src nativeBuildInputs;
│           outputHashMode = "recursive";
│           outputHashAlgo = "sha256";
│  -        outputHash = "sha256-5YRYCMrGi8DsJcH1SJtJhbdVEEaZ9WI467xGl1ClglY=";
│  +        outputHash = "sha256-x2tViAfqwQimeiPtOzBYF8iJ466hAfLYXpZC2sY38vE=";
│         }
│         ''
│           runPhase unpackPhase
```
