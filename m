From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add stenv.cc.cc.lib to fix loading shared libraries: libstdc++.so.6
Date: Fri, 03 Nov 2023 18:38:29 +0000
Message-ID: <265275.c1792951545@nixpkgs.nixlore.dev>
In-Reply-To: <265275@nixpkgs.nixlore.dev>
References: <265275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265275#issuecomment-1792951545
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same fix in another PR, i didnt need the autopatchelfhook, can i ask what you needed it for ?
here is my PR for reference https://github.com/NixOS/nixpkgs/pull/262972
(I'm still waiting for a fix for a problem in postgresql on master before continuing. You might be interested).
