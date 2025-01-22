From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweethome3d: fix list of platforms and darwin build
Date: Wed, 22 Jan 2025 12:07:35 +0000
Message-ID: <359837.c2607074404@nixpkgs.nixlore.dev>
In-Reply-To: <359837@nixpkgs.nixlore.dev>
References: <359837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359837#issuecomment-2607074404
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened #375760 where I use `ant macosxBundle` in the darwin generation. This produces an app bundle containing libs supporting aarch64.

https://github.com/user-attachments/assets/4f9d5937-5556-4830-bf76-ce4618c290f7
