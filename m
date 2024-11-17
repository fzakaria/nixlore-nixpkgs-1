From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gradio: fix build
Date: Sun, 17 Nov 2024 11:49:59 +0000
Message-ID: <356645.c2481211981@nixpkgs.nixlore.dev>
In-Reply-To: <356645@nixpkgs.nixlore.dev>
References: <356645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356645#issuecomment-2481211981
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 356645`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python311Packages.private-gpt
- python311Packages.private-gpt.dist

  :white_check_mark: 16 packages built:

- private-gpt
- private-gpt.dist
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gradio.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :x: 12 packages failed to build:

- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gradio.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist

---
### `x86_64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 12 packages built:

- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gradio.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 12 packages built:

- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gradio.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
