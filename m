From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oterm: crash when creating new chat with `TypeError: OptionList.add_option() got an unexpected keyword argument 'item'`
Date: Tue, 25 Mar 2025 21:24:31 +0000
Message-ID: <392681.c2752582227@nixpkgs.nixlore.dev>
In-Reply-To: <392681@nixpkgs.nixlore.dev>
References: <392681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392681#issuecomment-2752582227
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to patch out the use of git at build time. I think there are some examples in python-modules. Maybe I'll find one quickly
