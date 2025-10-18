From: "Run1e" <Run1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Sat, 18 Oct 2025 15:26:15 +0000
Message-ID: <288037.c3418582018@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3418582018
X-GitHub-Login: Run1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dcdq Massive thanks for the investigation! Likewise I don't entirely understand how it all glues together but at least this seemingly answers my questions.

I have multiple nodes with one gpu each, so afaict I can simply request `nvidia.com/gpu-0: "1"` or `nvidia.com/gpu-all: "1"` and I should be good.
