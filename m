From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Mon, 17 Mar 2025 23:09:21 +0000
Message-ID: <374771.c2731157881@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2731157881
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed that they say `blueprint-compiler` is no longer needed. Will remove that and add `vulkan-tools` to `buildInputs` once I verify that it still builds.

> I do have vulkan-tools / vulkaninfo available on my system yet the Vulkan information as you can see in the screenshot in my last message isn't being read. Could that be an issue with packaging or do you thing I should ask upstream about this as well?

Not sure if it will make a difference but try adding `vulkan-tools` to `buildInputs` of this package.
