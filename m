From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puppet-bolt: do not reset default gem config
Date: Fri, 31 May 2024 13:34:28 +0000
Message-ID: <316023.r2090851755@nixpkgs.nixlore.dev>
In-Reply-To: <316023@nixpkgs.nixlore.dev>
References: <316023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316023#pullrequestreview-2090851755
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* `puppet-bolt` builds and runs fine on x86_64-linux :heavy_check_mark: 
* `dontPatchShebangs` still working
* However, ofborg eval for darwin does not pass, and looks like it is related to another package (amazonka)

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
