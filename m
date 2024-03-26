From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Tue, 26 Mar 2024 23:05:44 +0000
Message-ID: <296284.c2021613852@nixpkgs.nixlore.dev>
In-Reply-To: <296284@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#issuecomment-2021613852
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think once MLIR is added, these options should be enabled by default, with vulkan being optional.

```
-DMLIR_ENABLE_VULKAN_RUNNER=ON \
-DMLIR_ENABLE_SPIRV_CPU_RUNNER=ON \
-DMLIR_ENABLE_EXECUTION_ENGINE=ON \
```
