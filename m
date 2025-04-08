From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stac-validator: 3.5.0 -> 3.6.0
Date: Tue, 08 Apr 2025 06:21:03 +0000
Message-ID: <397004.c2785351523@nixpkgs.nixlore.dev>
In-Reply-To: <397004@nixpkgs.nixlore.dev>
References: <397004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397004#issuecomment-2785351523
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Release notes](https://github.com/stac-utils/stac-validator/releases/tag/v3.6.0):

## v3.6.0 - 2025-03-25

## Added

 -   If a validation error occurs in recursive mode only show the invalid items unless verbose mode is on. https://github.com/stac-utils/stac-validator/pull/243
-    Added ability to validate extensions of Collections https://github.com/stac-utils/stac-validator/pull/243
-    Improve error reporting through use of [best_match](https://python-jsonschema.readthedocs.io/en/stable/errors/#best-match-and-relevance) https://github.com/stac-utils/stac-validator/pull/243
-    Add schema-map option similar to [stac-node-validator SchemaMap](https://github.com/stac-utils/stac-node-validator?tab=readme-ov-file#usage) to allow validation against local copies of schemas. https://github.com/stac-utils/stac-validator/pull/243

## What's Changed

-    Some general improvements / discussion by @cpaulik in https://github.com/stac-utils/stac-validator/pull/243
    Update for v3.6.0 release by @jonhealy1 in https://github.com/stac-utils/stac-validator/pull/244

## New Contributors

-    @cpaulik made their first contribution in https://github.com/stac-utils/stac-validator/pull/243
