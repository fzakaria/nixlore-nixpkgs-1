From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update beeper 4.0.623 and add zh4ngx as maintainer
Date: Thu, 17 Apr 2025 21:59:56 +0000
Message-ID: <395624.c2814101157@nixpkgs.nixlore.dev>
In-Reply-To: <395624@nixpkgs.nixlore.dev>
References: <395624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395624#issuecomment-2814101157
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to note is this depends on #399356 - otherwise `postExtract` won't run.
