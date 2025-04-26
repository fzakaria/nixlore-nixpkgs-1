From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] dxvk_2: 2.6 -> 2.6.1
Date: Sat, 26 Apr 2025 19:06:37 +0000
Message-ID: <398234.c2832536606@nixpkgs.nixlore.dev>
In-Reply-To: <398234@nixpkgs.nixlore.dev>
References: <398234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398234#issuecomment-2832536606
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error is this:

```
FAILED: src/dxvk/libdxvk.a.p/dxvk_context.cpp.obj
x86_64-w64-mingw32-g++ -Isrc/dxvk/libdxvk.a.p -Isrc/dxvk -I../src/dxvk -I../include -I../include/vulkan/include -I../include/spirv/include -I. -fdiagnostics-co>
../src/dxvk/dxvk_context.cpp: In member function 'void dxvk::DxvkContext::adjustAttachmentLoadStoreOps(VkRenderingAttachmentInfo&, dxvk::DxvkAccess) const':
../src/dxvk/dxvk_context.cpp:2694:11: error: 'VK_ATTACHMENT_LOAD_OP_NONE' was not declared in this scope; did you mean 'VK_ATTACHMENT_LOAD_OP_LOAD'?
 2694 |         ? VK_ATTACHMENT_LOAD_OP_NONE
      |           ^~~~~~~~~~~~~~~~~~~~~~~~~~
      |           VK_ATTACHMENT_LOAD_OP_LOAD
```
