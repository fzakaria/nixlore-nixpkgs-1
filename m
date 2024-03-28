From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.flask-restx: fix build on Darwin
Date: Thu, 28 Mar 2024 08:18:58 +0000
Message-ID: <299630.c2024645880@nixpkgs.nixlore.dev>
In-Reply-To: <299630@nixpkgs.nixlore.dev>
References: <299630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299630#issuecomment-2024645880
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 299630` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- flexget
- flexget.dist

  6 packages built:

- lacus
- lacus.dist
- python311Packages.flask-restx
- python311Packages.flask-restx.dist
- python312Packages.flask-restx
- python312Packages.flask-restx.dist
