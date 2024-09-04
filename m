From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: unpin protobuf_21 where possible
Date: Wed, 04 Sep 2024 23:02:35 +0000
Message-ID: <339631.c2330294197@nixpkgs.nixlore.dev>
In-Reply-To: <339631@nixpkgs.nixlore.dev>
References: <339631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339631#issuecomment-2330294197
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marble should be OK, Python needs some care to ensure there's no random protobuf version conflicts when you use any two ML packages, no opinion on the rest.
