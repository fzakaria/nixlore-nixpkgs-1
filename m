From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use hash instead of sha256 attrbute for sri hashes
Date: Thu, 13 Mar 2025 10:32:49 +0000
Message-ID: <389461.c2720761321@nixpkgs.nixlore.dev>
In-Reply-To: <389461@nixpkgs.nixlore.dev>
References: <389461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389461#issuecomment-2720761321
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, there are few more places where `inherit`s need to be changed too, I'm currently working on this 👷
