From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.gunicorn: 22.0.0 -> 23.0.0
Date: Sat, 17 Aug 2024 16:44:28 +0000
Message-ID: <334522.c2294909535@nixpkgs.nixlore.dev>
In-Reply-To: <334522@nixpkgs.nixlore.dev>
References: <334522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334522#issuecomment-2294909535
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `mlflow`: `- gunicorn<23 not satisfied by version 23.0.0`
