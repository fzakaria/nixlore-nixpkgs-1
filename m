From: "longregen" <longregen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_18: 18.19.1 -> 18.20.1
Date: Wed, 24 Apr 2024 13:26:15 +0000
Message-ID: <301508.c2074947953@nixpkgs.nixlore.dev>
In-Reply-To: <301508@nixpkgs.nixlore.dev>
References: <301508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301508#issuecomment-2074947953
X-GitHub-Login: longregen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this update changed something that broke the buid of the "kerberos" dependency of the "n8n" application. I'm not knowledgeable enough to understand why, but it looks like `node-gyp` can't build it again because of an API change of the native node-addon-api ("naapi").

[Gist](https://gist.github.com/longregen/9324f92cbebc287b04ecb38df1f876dc)
