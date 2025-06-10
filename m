From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: remove domenkozar from maintainers
Date: Tue, 10 Jun 2025 14:41:34 +0000
Message-ID: <415576.c2959527043@nixpkgs.nixlore.dev>
In-Reply-To: <415576@nixpkgs.nixlore.dev>
References: <415576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415576#issuecomment-2959527043
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can understand your frustration, but I think you are well aware that package maintenance and commit access don't depend on each other. Also, removal of commit access is something that can be reversed, it happened a few times already.

With that being said, I think this change is aligning your package maintainership closer with your [recent contribution history](https://github.com/NixOS/nixpkgs/pulls?page=1&q=is%3Apr+author%3Adomenkozar+is%3Aclosed+sort%3Acreated-desc), as you are notably keeping `cachix` and `devenv`, so it is a welcome change.

I think this is fine to merge once the formatting is fixed.
