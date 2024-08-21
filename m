From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Wed, 21 Aug 2024 14:46:10 +0000
Message-ID: <328472.rc1725187709@nixpkgs.nixlore.dev>
In-Reply-To: <328472.rc1721020391@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev> <328472.rc1721020391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472#discussion_r1725187709
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix

> That should work indeed! "Just" need to pass in the correct generator function.

Hmm, I do not know any "correct" JSON generator function.

---

I do not mean this PR has to support structured secrets.  I just want to add that supporting structured secrets does have its value.  For example, you may consider an attr name (in Nix lang) a secret.  For another example, the secret value may be a list of strings.
