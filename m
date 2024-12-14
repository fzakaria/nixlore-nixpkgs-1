From: "luxus" <luxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update aider
Date: Sat, 14 Dec 2024 10:24:43 +0000
Message-ID: <363275.r2503781128@nixpkgs.nixlore.dev>
In-Reply-To: <363275@nixpkgs.nixlore.dev>
References: <363275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363275#pullrequestreview-2503781128
X-GitHub-Login: luxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nurl https://github.com/BerriAI/litellm v1.55.2 2>/dev/null`

```nix
fetchFromGitHub {
  owner = "BerriAI";
  repo = "litellm";
  rev = "v1.55.2";
  hash = "sha256-XPQLOhnodgvxwbrS86k48BbNdhqk9K9u06/w1Nbla3E=";
}
```

`nurl https://github.com/Aider-AI/aider v0.69.0 2>/dev/null`

```nix
fetchFromGitHub {
  owner = "Aider-AI";
  repo = "aider";
  rev = "v0.69.0";
  hash = "sha256-fJLLWL31BLEpgBrYDq0E8t7GN9TyOA5pwt42H/Hqh58=";
}
```

here are the hashes of the newest versions
