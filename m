From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perf is potentially being miscompiled
Date: Sun, 28 Jan 2024 18:42:26 +0000
Message-ID: <282983.c1913686792@nixpkgs.nixlore.dev>
In-Reply-To: <282983@nixpkgs.nixlore.dev>
References: <282983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282983#issuecomment-1913686792
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ten0 yeah the perf derivation is weird, it uses the stdenv that was used to build the kernel. so you have to override the kernel package, otherwise perf won't pick that up.
