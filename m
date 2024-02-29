From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.19.2 pkg-config for protobuf-c
Date: Thu, 29 Feb 2024 18:07:46 +0000
Message-ID: <289979.r1909549070@nixpkgs.nixlore.dev>
In-Reply-To: <289979@nixpkgs.nixlore.dev>
References: <289979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289979#pullrequestreview-1909549070
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When I apply this to master and set `withDNSTAP ? true`, I get a failure
```
checking for library containing protobuf_c_message_pack... no
configure: error: The protobuf-c library was not found. Please install the development libraries for protobuf-c!
```
