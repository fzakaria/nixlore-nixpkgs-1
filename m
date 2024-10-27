From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.5.0 -> 1.7.1
Date: Sun, 27 Oct 2024 03:53:14 +0000
Message-ID: <351262.c2439831016@nixpkgs.nixlore.dev>
In-Reply-To: <351262@nixpkgs.nixlore.dev>
References: <351262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351262#issuecomment-2439831016
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build fails, please mark as broken if the failure is not new.

`error: boost::bad_format_string: format-string is ill-formed` in the log seems to be a red herring.
