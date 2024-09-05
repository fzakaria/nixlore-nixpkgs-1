From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: unpin protobuf_21 where possible
Date: Thu, 05 Sep 2024 07:11:30 +0000
Message-ID: <339631.c2330773872@nixpkgs.nixlore.dev>
In-Reply-To: <339631@nixpkgs.nixlore.dev>
References: <339631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339631#issuecomment-2330773872
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Python needs some care to ensure there's no random protobuf version conflicts when you use any two ML packages

Even though we're still using the same version of the Python protobuf library, and just changing the C++ one?
