From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gradio: 4.44.1 -> 5.1.0
Date: Thu, 31 Oct 2024 21:31:11 +0000
Message-ID: <349625.c2450848506@nixpkgs.nixlore.dev>
In-Reply-To: <349625@nixpkgs.nixlore.dev>
References: <349625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349625#issuecomment-2450848506
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 349625`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- private-gpt
- private-gpt.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 8 packages built:

- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
```bash
       > Checking runtime dependencies for gradio-5.1.0-py3-none-any.whl
       >   - aiofiles<24.0,>=22.0 not satisfied by version 24.1.0
       >   - markupsafe~=2.0 not satisfied by version 3.0.1
```
Unfortunately an update to 5.4.0 will not help much. Looks like we need to add `pythonRelaxDeps`.
