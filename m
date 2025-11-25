From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration for Chromium fails while Vulkan and VA-API are available
Date: Tue, 25 Nov 2025 20:01:39 +0000
Message-ID: <299773.c3577372188@nixpkgs.nixlore.dev>
In-Reply-To: <299773@nixpkgs.nixlore.dev>
References: <299773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299773#issuecomment-3577372188
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still isn't fixed upstream? Like I can see clearly that vulkaninfo works fine, every thing can use the GPU, but chromium as it is right now doesn't use it, and only has software acceleration.
