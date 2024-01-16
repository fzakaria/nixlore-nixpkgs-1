From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.systemd: fix build
Date: Tue, 16 Jan 2024 12:01:11 +0000
Message-ID: <281068.c1893603995@nixpkgs.nixlore.dev>
In-Reply-To: <281068@nixpkgs.nixlore.dev>
References: <281068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281068#issuecomment-1893603995
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer if the conditional would be inside the patch, like @nesteroff suggested. However, that would be a mass rebuild for glibc.
So let's go ahead with this and clean it up with a separate PR towards staging.
