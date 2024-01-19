From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken behaviour with fetchpatch extraPrefix parameter
Date: Fri, 19 Jan 2024 16:25:12 +0000
Message-ID: <282088.c1900718474@nixpkgs.nixlore.dev>
In-Reply-To: <282088@nixpkgs.nixlore.dev>
References: <282088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282088#issuecomment-1900718474
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your patch has paths starting with `node_modules/@sveltejs/adapter-node`, so if you want to apply it to a directory structure that contains `node_modules/...`, just leave it as is. If you want to apply it to a directory structure that contains `files/index.js`, then you want `relative`.
