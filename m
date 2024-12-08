From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbclPackages.cl-project: add skeleton.asd to output
Date: Sun, 08 Dec 2024 18:54:04 +0000
Message-ID: <363325.c2526326545@nixpkgs.nixlore.dev>
In-Reply-To: <363325@nixpkgs.nixlore.dev>
References: <363325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363325#issuecomment-2526326545
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The labes don't seem to show any difference, but nixpkgs-review result shows this:
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 363325`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- sbclPackages.openai-openapi-client
- sbclPackages.openapi-generator

  :white_check_mark: 8 packages built:

- sbclPackages.caveman2
- sbclPackages.caveman2-test
- sbclPackages.caveman2-widgets
- sbclPackages.caveman2-widgets-bootstrap
- sbclPackages.caveman2-widgets-bootstrap-test
- sbclPackages.caveman2-widgets-test
- sbclPackages.cl-project
- sbclPackages.cl-project-test
