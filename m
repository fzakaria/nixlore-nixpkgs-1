From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsync segfaults with `*** buffer overflow detected ***: terminated `
Date: Fri, 03 Nov 2023 09:03:50 +0000
Message-ID: <265014.c1792080376@nixpkgs.nixlore.dev>
In-Reply-To: <265014@nixpkgs.nixlore.dev>
References: <265014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265014#issuecomment-1792080376
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox rebuild with `hardeningDisable = ["fortify"]` and see if that "fixes" your problem. We need to to know if Arch is building with hardening or the segfault is just a silent defect there.
