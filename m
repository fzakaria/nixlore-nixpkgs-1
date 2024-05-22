From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-by-name: remove concurrency group
Date: Wed, 22 May 2024 05:53:42 +0000
Message-ID: <313345.c2123918953@nixpkgs.nixlore.dev>
In-Reply-To: <313345@nixpkgs.nixlore.dev>
References: <313345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313345#issuecomment-2123918953
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering if we can do some api inspection on `edited` events and early return if base branch is not changed.

@willbush While this is possible for sure, API requests are a pretty limited resource. Not sure what nixpkgs' quota is, but in other projects I run into rate-limiting quite often.
