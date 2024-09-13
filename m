From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Fri, 13 Sep 2024 09:31:54 +0000
Message-ID: <341414.c2348487586@nixpkgs.nixlore.dev>
In-Reply-To: <341414@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#issuecomment-2348487586
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps renaming `defaultMimeTypes` to `mimeTypeIncludeFiles`, and make it a `listOf path`?

Convert the ${pkgs.mailcap}/etc/nginx/mime.types file to this form?
```
  mimeTypes = {
    "application/A2L"= [ "a2l" ];
    "application/AML"= [ "aml" ];
    "application/andrew-inset"= [ "ez" ];
    ...
```
