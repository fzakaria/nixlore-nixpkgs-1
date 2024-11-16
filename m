From: "VanCoding" <VanCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications in gnome-shell have black border when not maximized
Date: Sat, 16 Nov 2024 10:07:01 +0000
Message-ID: <353588.c2480501895@nixpkgs.nixlore.dev>
In-Reply-To: <353588@nixpkgs.nixlore.dev>
References: <353588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353588#issuecomment-2480501895
X-GitHub-Login: VanCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this as well now. Probably has to to with the hybrid AMD iGPU and NDVIDIA dGPU of my notebook.

The following line fixes it temporarily for me:
```nix
  # temporary fix for https://github.com/NixOS/nixpkgs/issues/353588
  environment.variables.GSK_RENDERER = "gl";
```
