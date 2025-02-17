From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave: fix vulkan support
Date: Mon, 17 Feb 2025 13:26:26 +0000
Message-ID: <378184.c2663137532@nixpkgs.nixlore.dev>
In-Reply-To: <378184@nixpkgs.nixlore.dev>
References: <378184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378184#issuecomment-2663137532
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No matter what flags I pass, I'm unable to get ANGLE to work.

How does ANGLE not working manifest for you? Crash on launch?

I need ANGLE for videos to work at all when Vulkan is enabled, otherwise all I get is an empty white screen. Hardware video decoding doesn't matter here.
![image](https://github.com/user-attachments/assets/ae20c2ee-883d-498a-97e4-d5233f4bba3e)
