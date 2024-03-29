From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] VulkanMemoryAllocator: init at 3.0.1
Date: Fri, 29 Mar 2024 23:19:42 +0000
Message-ID: <291890.rc1544946092@nixpkgs.nixlore.dev>
In-Reply-To: <291890.patch.8fa8bd3aa42e@nixpkgs.nixlore.dev>
References: <291890@nixpkgs.nixlore.dev> <291890.patch.8fa8bd3aa42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291890#discussion_r1544946092
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/VulkanMemoryAllocator/package.nix b/pkgs/by-name/vu/VulkanMemoryAllocator/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Easy to integrate Vulkan memory allocation library.";
> +    homepage    = "https://gpuopen.com/vulkan-memory-allocator/";
> +    platforms   = platforms.unix ++ platforms.windows;
> +    license     = licenses.mit;
> +    maintainers = [ maintainers.djburgess ];

```suggestion
  meta = with lib; {
    description = "Easy to integrate Vulkan memory allocation library.";
    homepage = "https://gpuopen.com/vulkan-memory-allocator/";
    platforms = platforms.unix ++ platforms.windows;
    license = licenses.mit;
    maintainers = [ maintainers.djburgess ];
```
