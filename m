From: "Snarpix" <Snarpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix venv creation in Python environments
Date: Fri, 06 Jun 2025 11:06:35 +0000
Message-ID: <297628.c2948905413@nixpkgs.nixlore.dev>
In-Reply-To: <297628@nixpkgs.nixlore.dev>
References: <297628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297628#issuecomment-2948905413
X-GitHub-Login: Snarpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand correctly this should fix the 
https://github.com/NixOS/nixpkgs/issues/66366 AKA sys.prefix != sys.base_prefix issue.
But it seems that in current staging this PR was overwritten, and current python312 package is considered venv.
Is there a way I can fix this?
