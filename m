From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libfprint-2-tod1-vfs0090
Date: Fri, 04 Apr 2025 08:42:49 +0000
Message-ID: <390101.c2777962032@nixpkgs.nixlore.dev>
In-Reply-To: <390101@nixpkgs.nixlore.dev>
References: <390101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390101#issuecomment-2777962032
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently on mobile, so digging through the error messages is kind of hard, but I would try to remove the first overlay, as it is also represented by the line above the `mesonFlags`.
