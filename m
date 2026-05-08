From: "KyleSanderson" <KyleSanderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] OneAPI Packages
Date: Fri, 08 May 2026 17:02:17 +0000
Message-ID: <367722.c4408291896@nixpkgs.nixlore.dev>
In-Reply-To: <367722@nixpkgs.nixlore.dev>
References: <367722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367722#issuecomment-4408291896
X-GitHub-Login: KyleSanderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Offtopic, but, guys, thanks for your efforts. When this is done, we'll be able to have llama-cpp-sycl. Hopefully faster than vulkan haha.

It's not at this time, Intel's basically abandoned this backend and is focused on vulkan with llama. vLLM has dedicated engineers on it, but that's for their DC line. I have a very large build script to get all of this built, and add NPU support to the nixpkg with the driver, but it's all quite fiddly.
