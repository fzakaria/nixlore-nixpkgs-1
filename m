From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix a symlink and use a smaller rocm path
Date: Mon, 25 Mar 2024 07:28:47 +0000
Message-ID: <298575.c2017379752@nixpkgs.nixlore.dev>
In-Reply-To: <298575@nixpkgs.nixlore.dev>
References: <298575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298575#issuecomment-2017379752
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ulrikstrid did you remeber to enable `acceleration = "rocm";`? Those logs look like mine when not compiled with rocm support.
