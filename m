From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove lib.mdDoc
Date: Tue, 16 Apr 2024 15:44:07 +0000
Message-ID: <303841.c2059401037@nixpkgs.nixlore.dev>
In-Reply-To: <303841@nixpkgs.nixlore.dev>
References: <303841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303841#issuecomment-2059401037
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, was most concerned that the scope of this PR would cause it to go into "conflict limbo".

Removal of the `lib.mdDoc` entry was on me, should be an eval warning, not a hard "`mdDoc` could not be found" error.

Edit: thank you @eclairevoyant for the fix
