From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicost: init at 1.1.18
Date: Sun, 08 Mar 2026 14:46:44 +0000
Message-ID: <301782.rc2901929203@nixpkgs.nixlore.dev>
In-Reply-To: <301782.patch.23795f450159@nixpkgs.nixlore.dev>
References: <301782@nixpkgs.nixlore.dev> <301782.patch.23795f450159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301782#discussion_r2901929203
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicost/package.nix b/pkgs/by-name/ki/kicost/package.nix

the following needs to be added to this:

beautifulsoup4
    lxml
    xlsxwriter
    tqdm
    requests
    validators
    wxpython
    colorama
    pyyaml
    kicost-digikey-api-v3
buildPythonApplication

the following needs to be removed:

python3
