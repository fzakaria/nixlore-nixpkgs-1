From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrio-desktop: migrate to fixup-yarn-lock
Date: Thu, 15 Aug 2024 07:15:23 +0000
Message-ID: <323884.c2290798169@nixpkgs.nixlore.dev>
In-Reply-To: <323884@nixpkgs.nixlore.dev>
References: <323884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323884#issuecomment-2290798169
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious, for our needs we only actually need the resulting `node_modules` folder that we would get after installing the package's `yarn.lock`/`package.json`. Is there a more ergonomic way to get that? Otherwise, looks good.
