From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] libxml2: add patch for 5 CVEs
Date: Thu, 17 Jul 2025 08:04:38 +0000
Message-ID: <425246.c3083051717@nixpkgs.nixlore.dev>
In-Reply-To: <425246@nixpkgs.nixlore.dev>
References: <425246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425246#issuecomment-3083051717
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Due to the high rebuild count I switched to `staging-25.05` which caused a merge conflict with that `xml-attr-extra.patch` you mentioned. I kept that patch, but I'm not sure if it still builds
