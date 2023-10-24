From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 23.3.13.6 -> 23.8.4.69
Date: Tue, 24 Oct 2023 08:04:24 +0000
Message-ID: <263026.c1776720469@nixpkgs.nixlore.dev>
In-Reply-To: <263026@nixpkgs.nixlore.dev>
References: <263026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263026#issuecomment-1776720469
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the build is failing. I'm currently looking into it.
`       > ParserSystemQuery.cpp:(.text+0x20e8): undefined reference to DB::ServerType::serverTypeToString(DB::ServerType::Type)'`
