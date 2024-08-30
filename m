From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: improve error message when option is being accessed that isn't defined
Date: Fri, 30 Aug 2024 11:22:29 +0000
Message-ID: <338362.c2320910178@nixpkgs.nixlore.dev>
In-Reply-To: <338362@nixpkgs.nixlore.dev>
References: <338362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338362#issuecomment-2320910178
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to add an additional field to options, overriding the message (Or just print the option description)? Then they would be able to provide additional contexts and links to documentations.
