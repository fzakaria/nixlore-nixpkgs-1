From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: reintroduce nvidia runtime wrappers
Date: Tue, 01 Jul 2025 18:16:47 +0000
Message-ID: <421088.c3025063033@nixpkgs.nixlore.dev>
In-Reply-To: <421088@nixpkgs.nixlore.dev>
References: <421088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421088#issuecomment-3025063033
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker 

> And to clarify, this shouldn't conflict with using the CDI options with Docker or Podman, correct?

No, not at all. Both `—-device` and `—-gpus` are supported, and `—-device` (CDI) is recommended.
