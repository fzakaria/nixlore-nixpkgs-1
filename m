From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-ge isn't automatically installed to steam
Date: Mon, 16 Dec 2024 17:59:54 +0000
Message-ID: <365497.c2546291874@nixpkgs.nixlore.dev>
In-Reply-To: <365497@nixpkgs.nixlore.dev>
References: <365497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365497#issuecomment-2546291874
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is actually a dummy package, that gets altered by the module.
The module description does okayish give the hint to not use it by the description `Steam dependencies (dummy package, do not use)`. Still glad that we found the issue :slightly_smiling_face:
