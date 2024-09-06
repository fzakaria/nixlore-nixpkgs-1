From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent revision broken sway while WLR_RENDER=vulkan
Date: Fri, 06 Sep 2024 17:18:31 +0000
Message-ID: <340114.c2334500421@nixpkgs.nixlore.dev>
In-Reply-To: <340114@nixpkgs.nixlore.dev>
References: <340114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340114#issuecomment-2334500421
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's some issue with vulkan the recent version. I set chrome experimental [features](https://github.com/oluceps/nixos-config/blob/92ad50e03dde2c9faed0e0e922e1616fa052350a/hosts/graphBase.nix#L24) `Vulkan,VulkanFromANGLE,DefaultANGLEVulkan` and it also appeared blank screen after I set full-screen playing video.

edit: Please ignore the above. This still exists even though I disabled these features. maybe they are not related.
