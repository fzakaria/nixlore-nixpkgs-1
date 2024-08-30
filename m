From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsConf: accept 'includes'
Date: Fri, 30 Aug 2024 05:41:46 +0000
Message-ID: <324516.c2320122781@nixpkgs.nixlore.dev>
In-Reply-To: <324516@nixpkgs.nixlore.dev>
References: <324516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324516#issuecomment-2320122781
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke fontconfig on actual desktop systems, for everyone, because the default fonts.conf no longer has the include directories. Do we really need a nuclear waste comment on EVERY fontconfig file?
