From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python3Packages.drf-extra-fields: fix tests exclusion
Date: Tue, 15 Jul 2025 14:25:00 +0000
Message-ID: <425442.r3020667329@nixpkgs.nixlore.dev>
In-Reply-To: <425442@nixpkgs.nixlore.dev>
References: <425442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425442#pullrequestreview-3020667329
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with nixpkgs-review, and building a modified NetBox test that adds the `netbox-documents` plugin.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425442`
Commit: `b49d68e48ebcfbf7a9d9d028edf3252ae4d15c11`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
