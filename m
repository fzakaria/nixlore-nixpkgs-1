From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 21:23:41 +0000
Message-ID: <368404.c2564040990@nixpkgs.nixlore.dev>
In-Reply-To: <368404@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#issuecomment-2564040990
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can provide an option to build without gtk? kde users may want

No. The GLFW frontend is missing many features and is intended only for a rapid edit/compile/test cycle for developers. The macOS frontend only works on macOS, obviously. A native Qt frontend is possible, but that wildly out of the scope of a packaging request.
