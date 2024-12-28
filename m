From: "rhodes-b" <rhodes-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Sat, 28 Dec 2024 01:41:55 +0000
Message-ID: <368404.c2564132756@nixpkgs.nixlore.dev>
In-Reply-To: <368404@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#issuecomment-2564132756
X-GitHub-Login: rhodes-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can provide an option to build without gtk? kde users may want
> 
> No. The GLFW frontend is missing many features and is intended only for a rapid edit/compile/test cycle for developers. The macOS frontend only works on macOS, obviously. A native Qt frontend is possible, but that wildly out of the scope of a packaging request.

To make this more explicit this is a quote from mitchell below, and it will continue to be a developer only runtime
> Note the GLFW build has bugs, memory corruption, crashes, and is missing dozens of features. It’s only used for Dev and isn’t suitable for daily use.
