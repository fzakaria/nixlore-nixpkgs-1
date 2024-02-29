From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 6 is unable to pick up plugins on non-NixOS
Date: Thu, 29 Feb 2024 04:02:39 +0000
Message-ID: <270028.c1970355928@nixpkgs.nixlore.dev>
In-Reply-To: <270028@nixpkgs.nixlore.dev>
References: <270028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270028#issuecomment-1970355928
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are valid use cases for both ways: users might want to replace the wrapped plugins with the ones in their PATH. I think this is even a more wide spread use case than replaceDependency. Maybe we shall add another set of environment variables with even higher precedence?
