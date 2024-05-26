From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {ed,gzip,gawk,gnugrep}: Add bash to buildInputs
Date: Sun, 26 May 2024 16:04:07 +0000
Message-ID: <314660.r2079683988@nixpkgs.nixlore.dev>
In-Reply-To: <314660@nixpkgs.nixlore.dev>
References: <314660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314660#pullrequestreview-2079683988
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make sense to use `runtimeShell` for this, or must these scripts use `bash` in particular?
