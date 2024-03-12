From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jprofiler: update icon hash
Date: Tue, 12 Mar 2024 21:09:08 +0000
Message-ID: <293628.c1992592998@nixpkgs.nixlore.dev>
In-Reply-To: <293628@nixpkgs.nixlore.dev>
References: <293628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293628#issuecomment-1992592998
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
curl 'https://www.ej-technologies.com/assets/content/header-product-jprofiler@2x-24bc4d84bd2a4eb641a5c8531758ff7c.png' --output a.png
nix hash file a.png 
sha256-XUmuqhnNv7mZ3Gb4A0HLSlfiJd5xbCExVsw3hmXHeVE=

```
i've attached a.png 
![a](https://github.com/NixOS/nixpkgs/assets/12160/3aed28ab-283e-4288-965e-5963edc5ccad)
