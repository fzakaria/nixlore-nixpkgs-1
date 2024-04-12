From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.gradio-pdf: 0.0.5 -> 0.0.7
Date: Fri, 12 Apr 2024 20:50:29 +0000
Message-ID: <302981.c2052510684@nixpkgs.nixlore.dev>
In-Reply-To: <302981@nixpkgs.nixlore.dev>
References: <302981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302981#issuecomment-2052510684
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 302981` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python312Packages.gradio
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist

  4 packages built:

- python311Packages.gradio
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gradio.dist

failures are due to diffusers not supporting py312
