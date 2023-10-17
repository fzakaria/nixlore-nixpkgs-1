From: "chefnaphtha" <chefnaphtha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: apple-color-emoji
Date: Tue, 17 Oct 2023 03:05:32 +0000
Message-ID: <261100.c1765588615@nixpkgs.nixlore.dev>
In-Reply-To: <261100@nixpkgs.nixlore.dev>
References: <261100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261100#issuecomment-1765588615
X-GitHub-Login: chefnaphtha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if this was done using runCommandLocal? good src would have to be figured out, maybe it's somehow possible to download fonts from apple without pulling whole macos recovery image?

i'm sure apple's file servers support the Range http header so one might be able to figure out a byte offset where the font is located in the dmg file and a way to extract the font without having the entire dmg but it's way too much work for such a simple thing
