From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtoolkit: Library libxkbcommon-x11.so could not be loaded
Date: Sun, 25 May 2025 20:32:32 +0000
Message-ID: <410892.c2908065988@nixpkgs.nixlore.dev>
In-Reply-To: <410892@nixpkgs.nixlore.dev>
References: <410892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410892#issuecomment-2908065988
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, merely adding `libxkbcommon` to `libPath` does not solve the problem.
