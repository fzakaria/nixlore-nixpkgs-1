From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsys-ui not seeing opengl
Date: Wed, 22 Nov 2023 15:24:50 +0000
Message-ID: <269215.c1822981648@nixpkgs.nixlore.dev>
In-Reply-To: <269215@nixpkgs.nixlore.dev>
References: <269215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269215#issuecomment-1822981648
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lcnbr eiher we forget to addOpenGLRunpath in cudatoolkit (didn't check but unlikely at this point), or you didn't enable the nvidia driver (I see the `hardware.opengl.enable`, but I didn't find any occurrences of "nvidia" in the linked repo)
