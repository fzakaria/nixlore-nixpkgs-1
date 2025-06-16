From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-pinyin-completion-rs: init at 0.2.3
Date: Mon, 16 Jun 2025 11:29:09 +0000
Message-ID: <416030.c2976179771@nixpkgs.nixlore.dev>
In-Reply-To: <416030@nixpkgs.nixlore.dev>
References: <416030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416030#issuecomment-2976179771
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I don't quite understand what this tool is trying to achieve? Let me type pinyin quickly in bash?

It is to add Pinyin-based auto-completion support for Chinese file names in Bash. By default, Bash can only complete file names by their actual characters—so typing "技" and pressing tab might work for completing "技术", but typing "ji" won't. This tool allows you to type the Pinyin (like "js" or "ji") and still complete to "技术".
