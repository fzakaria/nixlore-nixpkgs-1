From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kernel/common-config: add MEM_ALLOC_PROFILING by default
Date: Mon, 27 May 2024 15:30:07 +0000
Message-ID: <315100.c2133701130@nixpkgs.nixlore.dev>
In-Reply-To: <315100@nixpkgs.nixlore.dev>
References: <315100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315100#issuecomment-2133701130
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even when disabled by default, there appears to be a significant performance overhead, I don't think this should be enabled:
![image](https://github.com/NixOS/nixpkgs/assets/24614168/a5ac98dc-7826-47e3-883a-b475035acfa1)
https://lwn.net/Articles/948695/
