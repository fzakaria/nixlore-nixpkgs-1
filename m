From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apple-cursor: 2.0.0 -> 2.0.1
Date: Mon, 02 Sep 2024 14:55:26 +0000
Message-ID: <336881.c2324930773@nixpkgs.nixlore.dev>
In-Reply-To: <336881@nixpkgs.nixlore.dev>
References: <336881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336881#issuecomment-2324930773
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems ambiguous since I wouldn’t be surprised if the standard arrow shape at least isn’t copyrightable, but since these are deliberately trying to precisely mimic a variety of fairly unique designs that aren’t found anywhere else but Apple platforms I think I’d feel more comfortable with e.g.:

```nix
license = [
  licenses.gpl3Only

  # Potentially a derivative work of copyrighted Apple designs
  licenses.unfree
];
```

Sorry to bring this up on a minor version bump!
