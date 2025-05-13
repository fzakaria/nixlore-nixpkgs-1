From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] added plugins vscode-js-debug as well as nvim-dap-vscode-js
Date: Tue, 13 May 2025 19:58:17 +0000
Message-ID: <406702.c2877795054@nixpkgs.nixlore.dev>
In-Reply-To: <406702@nixpkgs.nixlore.dev>
References: <406702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406702#issuecomment-2877795054
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> guess to avoid all the mails I will close this and reopen when the work is done. Maybe one question. Are nativeBuildInputs inherited by buildNpmPackage or what is the go on that?

idk if I get the question right but here is derivation with both build- and nativeBuildInputs as reference https://github.com/NixOS/nixpkgs/tree/01cb46842497b87cafe5cc2b37ffdb4103401e87/pkgs/applications/system/coolercontrol
