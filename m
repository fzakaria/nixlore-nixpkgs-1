From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-ui-server: init at 2.43.2
Date: Mon, 06 Oct 2025 21:01:21 +0000
Message-ID: <411164.c3374107637@nixpkgs.nixlore.dev>
In-Reply-To: <411164@nixpkgs.nixlore.dev>
References: <411164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411164#issuecomment-3374107637
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I missed that part. The commit message is also updated now. I am still not sure about how the update script works and how to test it. Reading the [documentation](https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts), it seems to suggest that the following would work for simple cases like this.

```nix
passthru.updateScript = nix-update-script { };
```

Can you confirm? Thanks a lot!
