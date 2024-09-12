From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add option addMimeTypes
Date: Thu, 12 Sep 2024 18:38:59 +0000
Message-ID: <341414.c2346989179@nixpkgs.nixlore.dev>
In-Reply-To: <341414@nixpkgs.nixlore.dev>
References: <341414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341414#issuecomment-2346989179
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of conditioning the use of `defaultMimeTypes` on the custom mime-types being empty, would it make sense to make `defaultMimeTypes` nullable?

If `defaultMimeTypes` is not disabled then new types will be added to existing types and cannot be changed.

The `defaultMimeTypes` parameter was added in an attempt to reassign to a new list of mime-types in the future, but failed to add the media-types package.
