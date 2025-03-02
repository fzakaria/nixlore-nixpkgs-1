From: "pkoch" <pkoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: 1.34.0 -> 1.35.0
Date: Sun, 02 Mar 2025 22:15:34 +0000
Message-ID: <374193.c2692935360@nixpkgs.nixlore.dev>
In-Reply-To: <374193@nixpkgs.nixlore.dev>
References: <374193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374193#issuecomment-2692935360
X-GitHub-Login: pkoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin @Chili-Man @ebzzry @vdemeester

The way forward seems to be to mark that build as expecting to fail (so we can turn it back on when the root issue is fixed), since that seems to be what upstream did.

Would a patch for that be welcome?
