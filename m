From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vulkan-validation-layers
Date: Thu, 15 Aug 2024 16:14:43 +0000
Message-ID: <334822.c2291626003@nixpkgs.nixlore.dev>
In-Reply-To: <334822@nixpkgs.nixlore.dev>
References: <334822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334822#issuecomment-2291626003
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it would compile if `spirv-tools` are added into `buildInputs`, but I'm not sure why.
