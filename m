From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zed-editor: 0.176.2 -> 0.176.3
Date: Thu, 05 Jun 2025 23:23:12 +0000
Message-ID: <387808.c2946878351@nixpkgs.nixlore.dev>
In-Reply-To: <387808@nixpkgs.nixlore.dev>
References: <387808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387808#issuecomment-2946878351
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> humm, `finalAttrs.finalPackage`, doesn't provide `override` or `overrideAttrs` instance. CC @drupol @philiptaron is this a feature or a bug?

It is not a bug -- that functionality is provided at a higher layer. The other way (accept `zed-editor` as an input) works in that case.
