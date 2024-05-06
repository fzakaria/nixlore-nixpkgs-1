From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic-desktop-video: refactor runpath resolution
Date: Mon, 06 May 2024 10:50:21 +0000
Message-ID: <309518.c2095730213@nixpkgs.nixlore.dev>
In-Reply-To: <309518@nixpkgs.nixlore.dev>
References: <309518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309518#issuecomment-2095730213
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-related: OBS needs

```nix
environment.sessionVariables = {
  LD_LIBRARY_PATH = [
    "${pkgs.blackmagic-desktop-video}/lib"
  ];
};
```

In order to be able to display the Blackmagic Capture source. Do you think it would make sense to add to the NixOS module, or could this have unforeseen side-effects in your opinion?
