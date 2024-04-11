From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: add cjson to obs-studio so RIST support is enabled
Date: Thu, 11 Apr 2024 13:56:05 +0000
Message-ID: <302830.c2049752809@nixpkgs.nixlore.dev>
In-Reply-To: <302830@nixpkgs.nixlore.dev>
References: <302830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302830#issuecomment-2049752809
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If obs-studio does not have the problems reported in the issue

It seems like the only thing mentioned in the issue is the build log. Since OBS is linked against librist just fine, this PR doesn't really change the resulting output.
