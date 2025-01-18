From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 7.0.1 -> 8.0.0
Date: Sat, 18 Jan 2025 06:43:46 +0000
Message-ID: <372777.r2560324725@nixpkgs.nixlore.dev>
In-Reply-To: <372777@nixpkgs.nixlore.dev>
References: <372777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372777#pullrequestreview-2560324725
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could consider adding an update script like `nix-update`.

```
  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--subpackage"
      "webui"
    ];
  };```
