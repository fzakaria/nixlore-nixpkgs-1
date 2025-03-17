From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Git: 2.48.1 -> 2.49.0
Date: Mon, 17 Mar 2025 09:30:49 +0000
Message-ID: <385402.c2728775135@nixpkgs.nixlore.dev>
In-Reply-To: <385402@nixpkgs.nixlore.dev>
References: <385402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385402#issuecomment-2728775135
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure,  if the src of a derivation points to a commit and uses the `.git` for extracting the revision description, that can change without changing the commit hash as one can create a tag pointing to a commit and that does not changes the commit, nor the hash isn't it?
