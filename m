From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snapcraft: 8.9.2 -> 8.9.4
Date: Sat, 14 Jun 2025 15:07:28 +0000
Message-ID: <416454.c2972821908@nixpkgs.nixlore.dev>
In-Reply-To: <416454@nixpkgs.nixlore.dev>
References: <416454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416454#issuecomment-2972821908
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416454`
Commit: `fa88a0570fc2e54da43f9168fc9b56efe232dd35`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- charmcraft
- charmcraft.dist
- snapcraft
- snapcraft.dist

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- charmcraft
- charmcraft.dist
- python312Packages.craft-application
- python312Packages.craft-application.dist
- python313Packages.craft-application
- python313Packages.craft-application.dist
- rockcraft
- rockcraft.dist
- snapcraft
- snapcraft.dist

  :white_check_mark: 4 packages built:

- python312Packages.craft-parts
- python312Packages.craft-parts.dist
- python313Packages.craft-parts
- python313Packages.craft-parts.dist

---

Error logs: `aarch64-linux`

python312Packages.craft-application
<pre>    {
        'name': 'my-name',
        'parts': {
            'my-part': {
                'build-environment': [
                    {
  -                     'BUILD_ON': 'arm64',
  ?                                   -
  +                     'BUILD_ON': 'amd64',
  ?                                    +
                    },
                ],
                'override-build': 'echo my-name',
                'plugin': 'nil',
                'source-tag': 'v1.2.3',
            },
        },
        'version': '1.2.3',
    }
= 284 failed, 3611 passed, 160 skipped, 17 deselected, 1 xfailed, 7 warnings in 61.70s (0:01:01) =</pre>

python313Packages.craft-application
<pre>    {
        'name': 'my-name',
        'parts': {
            'my-part': {
                'build-environment': [
                    {
  -                     'BUILD_ON': 'arm64',
  ?                                   -
  +                     'BUILD_ON': 'amd64',
  ?                                    +
                    },
                ],
                'override-build': 'echo my-name',
                'plugin': 'nil',
                'source-tag': 'v1.2.3',
            },
        },
        'version': '1.2.3',
    }
= 284 failed, 3611 passed, 160 skipped, 17 deselected, 1 xfailed, 7 warnings in 58.04s =</pre>
