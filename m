From: "javierhonduco" <javierhonduco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elfutils: Error linking libraries against `elfutils` with `undefined symbol: eu_search_tree_init`
Date: Tue, 27 May 2025 15:59:29 +0000
Message-ID: <373516.c2913125961@nixpkgs.nixlore.dev>
In-Reply-To: <373516@nixpkgs.nixlore.dev>
References: <373516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373516#issuecomment-2913125961
X-GitHub-Login: javierhonduco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @r-burns! This should really help. I have [just tested it on my project](https://github.com/javierhonduco/lightswitch/pull/248/files) and it works well 🎉 . I had to add `pkg-config` even though `enableDebuginfod` is set to false, but I would assume this is unrelated.
