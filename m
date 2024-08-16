From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Fri, 16 Aug 2024 11:22:31 +0000
Message-ID: <334269.c2293325674@nixpkgs.nixlore.dev>
In-Reply-To: <334269@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#issuecomment-2293325674
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't cross compile anymore to aarch64 due to missing doxygen and probably more: "kernel not defined or could not be autodetected".

This is https://git.lix.systems/lix-project/lix/issues/469, which seems to be fixed in https://gerrit.lix.systems/c/lix/+/1762. We should probably wait until that's merged upstream and pull down the patch here

edit: this also breaks *all* cross compile targets
