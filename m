From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roxctl: 4.3.5 -> 4.4.2
Date: Fri, 24 May 2024 05:48:28 +0000
Message-ID: <313426.c2128585381@nixpkgs.nixlore.dev>
In-Reply-To: <313426@nixpkgs.nixlore.dev>
References: <313426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313426#issuecomment-2128585381
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally:

```
=> nurl https://github.com/stackrox/stackrox/ 4.4.2
$ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:stackrox/stackrox/4.4.2
fetchFromGitHub {
  owner = "stackrox";
  repo = "stackrox";
  rev = "4.4.2";
  hash = "sha256-OHDQr83EQn0qjObuzldRAa9fDv1itqipkDRcKdt3kxg=";
}
```

I guess it's just upstream moved their version tag
