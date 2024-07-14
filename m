From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Sun, 14 Jul 2024 16:37:31 +0000
Message-ID: <327063.c2227407678@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2227407678
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need all the data in the Cargo.lock file.  (We could drop the `dependencies` array that every package has.)
