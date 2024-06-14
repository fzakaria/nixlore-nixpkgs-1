From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vue-language-server: init at 2.0.21
Date: Fri, 14 Jun 2024 21:42:42 +0000
Message-ID: <319134.c2168800352@nixpkgs.nixlore.dev>
In-Reply-To: <319134@nixpkgs.nixlore.dev>
References: <319134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319134#issuecomment-2168800352
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, @a-kenji , @lelgenio I've updated this PR according to your suggestions. This PR now includes vue-language-server (based on [@vue/language-server in npm](https://www.npmjs.com/package/@vue/language-server)) as a standalone package build with `buildNpmPackage`. Furthermore, it removes the deprecated [nodepackages.@volar/vue-language-server](https://www.npmjs.com/package/@volar/vue-language-server). 
Would you take another look?
