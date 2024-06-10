From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_8_19: 8.19.1 -> 8.19.2
Date: Mon, 10 Jun 2024 15:43:49 +0000
Message-ID: <318817.c2158704747@nixpkgs.nixlore.dev>
In-Reply-To: <318817@nixpkgs.nixlore.dev>
References: <318817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318817#issuecomment-2158704747
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl According to the documentation that I found [here](https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq), we apparently can disable the auto-update by adding a comment in the derivation:

```nix
# nixpkgs-update: no auto update
```
