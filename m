From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gradio: 5.1.0 -> 5.11.0
Date: Wed, 15 Jan 2025 14:12:40 +0000
Message-ID: <371430.c2592962430@nixpkgs.nixlore.dev>
In-Reply-To: <371430@nixpkgs.nixlore.dev>
References: <371430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371430#issuecomment-2592962430
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The files in `gradio/templates/*` seems to be missing, the readme says to run `pnpm build` to get those, which is also done in upstream ci:

https://github.com/gradio-app/gradio/blob/070cab5d2e5fd3aabf4b1020e46b892446308ace/.github/workflows/publish.yml#L34C15-L34C87
