From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freerdp: drop freerdp 2.x, move to by-name
Date: Tue, 25 Mar 2025 13:56:38 +0000
Message-ID: <392754.c2751352735@nixpkgs.nixlore.dev>
In-Reply-To: <392754@nixpkgs.nixlore.dev>
References: <392754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392754#issuecomment-2751352735
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit ordering isn't ideal, because in the middle of the two commits we have packages depending on an alias.  Could it be structured as follows?

1. Point freerdp to 3
2. treewide to use unversioned freerdp
3. Remove freerdp2 and move freerdp3 to be an alias
