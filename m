From: "knownasred" <knownasred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabird: init at 0.2.2
Date: Sun, 03 Mar 2024 14:16:10 +0000
Message-ID: <292581.r1912995923@nixpkgs.nixlore.dev>
In-Reply-To: <292581@nixpkgs.nixlore.dev>
References: <292581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292581#pullrequestreview-1912995923
X-GitHub-Login: knownasred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and works as expected.

But I have taken a look at the "About" section, but "dev" is set to the version number.

I've taken a quick look at the actions they use to release a version, and it seems they make a patch to set the version in the app: https://github.com/getseabird/seabird/blob/1f1f4dbbeeb3a373032b4d6ddcafd6aa8b974e20/.github/workflows/release.yaml#L47C1-L47C62

Is that a comportment we want to replicate?

---
1 package built:
seabird

Result of `nixpkgs-review pr 292581` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- seabird

Reviewed-by: knownasred <knownasred@users.noreply.github.com>
