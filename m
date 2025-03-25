From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oterm: crash when creating new chat with `TypeError: OptionList.add_option() got an unexpected keyword argument 'item'`
Date: Tue, 25 Mar 2025 22:01:04 +0000
Message-ID: <392681.c2752647398@nixpkgs.nixlore.dev>
In-Reply-To: <392681@nixpkgs.nixlore.dev>
References: <392681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392681#issuecomment-2752647398
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @FliegendeWurst ! After some testing I can confirm that with the updated mcp, oterm 0.9.5 builds and does not crash at runtime anymore.
