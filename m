From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-utility-libraries: 1.3.270 -> 1.3.268
Date: Wed, 22 Nov 2023 14:33:41 +0000
Message-ID: <268730.c1822887117@nixpkgs.nixlore.dev>
In-Reply-To: <268730@nixpkgs.nixlore.dev>
References: <268730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268730#issuecomment-1822887117
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FODs won't get rebuilt as long as it's already in your store, try replacing the hash with `lib.fakeHash` and build again.
