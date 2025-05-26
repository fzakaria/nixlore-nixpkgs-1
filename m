From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] gcli: fix Darwin build
Date: Mon, 26 May 2025 07:03:20 +0000
Message-ID: <410988.r2867474712@nixpkgs.nixlore.dev>
In-Reply-To: <410988@nixpkgs.nixlore.dev>
References: <410988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410988#pullrequestreview-2867474712
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this can be backported as-is. Note that in the meantime the newly released 2.8.0 has come out and the automated PR is now clashing with this patch. Not being too familiar with backports into stable releases, I'd still say this could go in and the update could (or could not) follow after.

Reviewed-by: kenranunderscore <kenranunderscore@users.noreply.github.com>
