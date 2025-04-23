From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] netbox_4_1: 4.1.7 -> 4.1.11
Date: Wed, 23 Apr 2025 12:42:39 +0000
Message-ID: <401083.r2787159212@nixpkgs.nixlore.dev>
In-Reply-To: <401083@nixpkgs.nixlore.dev>
References: <401083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401083#pullrequestreview-2787159212
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just checked, and it's only the `python311` versions that fail, which is expected because the NetBox is a `python3` (Python 3.12) package.

NetBox plugins are only expected to work with NetBox' Python.

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
