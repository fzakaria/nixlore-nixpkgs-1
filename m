From: "henkery" <henkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.16.1 -> 4.18.0
Date: Thu, 16 Nov 2023 07:52:39 +0000
Message-ID: <264431.c1813946800@nixpkgs.nixlore.dev>
In-Reply-To: <264431@nixpkgs.nixlore.dev>
References: <264431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264431#issuecomment-1813946800
X-GitHub-Login: henkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed caused by running `yarn release` 
passing `--offline` to that doesn't seem to change much so I will check if in any post-install scripts there are any `yarn install`'s that need patching
