From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Mon, 17 Mar 2025 22:50:05 +0000
Message-ID: <374771.c2731126619@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2731126619
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing I noticed is this release's changelog states:
> The `vulkaninfo` command from `vulkan-tools` is now required. Without it vulkan information will not be displayed.

I do have `vulkan-tools` / `vulkaninfo` available on my system yet the Vulkan information as you can see in the screenshot in my last message isn't being read. Could that be an issue with packaging or do you thing I should ask upstream about this as well?
