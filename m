From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda-build: init at 25.5.0
Date: Wed, 09 Jul 2025 20:44:45 +0000
Message-ID: <423544.rc2195939252@nixpkgs.nixlore.dev>
In-Reply-To: <423544.patch.9f5a48abda79@nixpkgs.nixlore.dev>
References: <423544@nixpkgs.nixlore.dev> <423544.patch.9f5a48abda79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423544#discussion_r2195939252
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/evalidate/default.nix b/pkgs/development/python-modules/evalidate/default.nix

Add `pytestCheckHook` and `pythonImportsCheck`.
