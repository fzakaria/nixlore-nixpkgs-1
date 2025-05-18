From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add patch to fix build on x86_64-darwin
Date: Sun, 18 May 2025 03:11:23 +0000
Message-ID: <408217.c2888735831@nixpkgs.nixlore.dev>
In-Reply-To: <408217@nixpkgs.nixlore.dev>
References: <408217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408217#issuecomment-2888735831
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 408217`

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/15091646666

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- backrest
- prometheus-restic-exporter
- resticprofile
- restique

  :white_check_mark: 9 packages built:

- git-annex-remote-rclone
- librclone
- python312Packages.rclone-python
- python312Packages.rclone-python.dist
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- rclone
- rclone.man
- restic

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- backrest
- resticprofile
- restique

  :white_check_mark: 10 packages built:

- git-annex-remote-rclone
- librclone
- prometheus-restic-exporter
- python312Packages.rclone-python
- python312Packages.rclone-python.dist
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- rclone
- rclone.man
- restic
