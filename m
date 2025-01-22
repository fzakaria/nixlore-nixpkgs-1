From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `uv`: fish shell completions don't work.
Date: Wed, 22 Jan 2025 17:06:08 +0000
Message-ID: <375867.c2607795899@nixpkgs.nixlore.dev>
In-Reply-To: <375867@nixpkgs.nixlore.dev>
References: <375867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375867#issuecomment-2607795899
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this. Completion in `bash` works fine on my end.
`uv generate-shell-completion fish` seems to give a correct output.
