From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix cuda support
Date: Thu, 04 Jul 2024 17:58:02 +0000
Message-ID: <324616.c2209412028@nixpkgs.nixlore.dev>
In-Reply-To: <324616@nixpkgs.nixlore.dev>
References: <324616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324616#issuecomment-2209412028
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abysssol yes, it is using the gpu. I think `CUDAToolkit_ROOT` is set up by the cuda hook already.
