From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicost: init at 1.1.18
Date: Sun, 08 Mar 2026 14:50:30 +0000
Message-ID: <301782.rc2901933005@nixpkgs.nixlore.dev>
In-Reply-To: <301782.patch.668a2c3a9d6d@nixpkgs.nixlore.dev>
References: <301782@nixpkgs.nixlore.dev> <301782.patch.668a2c3a9d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301782#discussion_r2901933005
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix b/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix

this needs to be added to this nix function:

inflection
    requests
    urllib3
    six
    certifi
    pyopenssl
    tldextract
    python-dateutil

this needs to be removed:

python3Packages
