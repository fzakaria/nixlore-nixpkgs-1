From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/libinput: Allow 'custom' acceleration profile
Date: Sun, 12 May 2024 20:36:44 +0000
Message-ID: <310631.r2051449733@nixpkgs.nixlore.dev>
In-Reply-To: <310631@nixpkgs.nixlore.dev>
References: <310631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310631#pullrequestreview-2051449733
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Mmmmmm... I personally tend to model this with a `types.attrTag` that allows options to be specified that are only relevant for the specific enum type, like this:
```nix
{
  custom.stepMotion = [ ... ];
}
# or
{
  adaptive.pointsMotion = [ ... ];
}
```

However I perfectly understand if this couldn't be done due to backwards compatibility reasons, or it's simply too complicated.
