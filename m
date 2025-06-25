From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starboard: 0.15.25 -> 0.15.26
Date: Wed, 25 Jun 2025 13:24:00 +0000
Message-ID: <419851.c3004763104@nixpkgs.nixlore.dev>
In-Reply-To: <419851@nixpkgs.nixlore.dev>
References: <419851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419851#issuecomment-3004763104
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419851`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/15877264027

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- starboard

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- starboard

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- starboard

---

Error logs: `x86_64-darwin`

starboard
<pre>                  },
              },
          }
      occurred

      /private/tmp/nix-build-starboard-0.15.26.drv-0/source/pkg/plugin/aqua/client/client_test.go:51
------------------------------
••••

Summarizing 1 Failure:

[Fail] The Aqua API client get auth header when the request succeeds [It] should make a request to fetch registries
/private/tmp/nix-build-starboard-0.15.26.drv-0/source/pkg/plugin/aqua/client/client_test.go:51

Ran 5 of 5 Specs in 0.010 seconds
FAIL! -- 4 Passed | 1 Failed | 0 Pending | 0 Skipped
--- FAIL: TestClient (0.01s)
FAIL
FAIL	github.com/aquasecurity/starboard/pkg/plugin/aqua/client	0.029s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- starboard
