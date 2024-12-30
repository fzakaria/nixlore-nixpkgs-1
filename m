From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rwalk: init at 0.9.0
Date: Mon, 30 Dec 2024 22:36:19 +0000
Message-ID: <366586.c2565976634@nixpkgs.nixlore.dev>
In-Reply-To: <366586@nixpkgs.nixlore.dev>
References: <366586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366586#issuecomment-2565976634
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should I now remove the lock file?

Yes. Also, replace the `"..."` with the correct hash.
And add
```nix
passthru = {
  updateScript = nix-update-script { };
};
```
just before `meta = `
