From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-identity: init at 1.1.1
Date: Tue, 08 Oct 2024 21:19:15 +0000
Message-ID: <340786.c2400841041@nixpkgs.nixlore.dev>
In-Reply-To: <340786@nixpkgs.nixlore.dev>
References: <340786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340786#issuecomment-2400841041
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @SuperSandro2000, I didn't know about those helper functions. And properly referencing ronn in the build inputs is also a good idea. I tried to commit the suggestions in GitHub, but the installShellFiles argument was missing. So I added it and squashed all the commits together for a clean git history.
