From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add libglvnd to rpath
Date: Wed, 22 Nov 2023 22:10:15 +0000
Message-ID: <268715.c1823570259@nixpkgs.nixlore.dev>
In-Reply-To: <268715@nixpkgs.nixlore.dev>
References: <268715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268715#issuecomment-1823570259
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@999eagle that's because your branch is based on a master from 4th Nov, before the last staging cycle was merged. So on your branch the issue was never introduced and everything works even without the fix.
