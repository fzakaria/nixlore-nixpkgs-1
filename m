From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit-cdi-generator should not mount nvidia-powerd when nvidia driver == 470
Date: Wed, 12 Jun 2024 21:54:24 +0000
Message-ID: <319201.c2163966124@nixpkgs.nixlore.dev>
In-Reply-To: <319201@nixpkgs.nixlore.dev>
References: <319201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319201#issuecomment-2163966124
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the report @DictXiong. You can also set `hardware.nvidia-container-toolkit.mount-nvidia-executables = false;` in the meantime. I'll open a PR as soon as possible.
