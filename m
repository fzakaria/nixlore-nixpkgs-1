From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slipshow: 0.2.0 -> 0.4.1
Date: Sat, 12 Jul 2025 16:59:00 +0000
Message-ID: <424632.c3065868615@nixpkgs.nixlore.dev>
In-Reply-To: <424632@nixpkgs.nixlore.dev>
References: <424632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424632#issuecomment-3065868615
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the new dependencies on `ocamlPackages.{cf,fsevents}{,-lwt}` are actually optional:

https://github.com/user-attachments/assets/364e5c0a-c484-4d3f-81cb-efffdc123ea9

(But I packaged them anyway in my repo at https://github.com/wegank/nur-packages)
