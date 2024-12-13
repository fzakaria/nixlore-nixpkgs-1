From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: openai-whisper-cpp with VULKAN support
Date: Fri, 13 Dec 2024 21:05:33 +0000
Message-ID: <349669.c2542379862@nixpkgs.nixlore.dev>
In-Reply-To: <349669@nixpkgs.nixlore.dev>
References: <349669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349669#issuecomment-2542379862
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amalgame21 I'm currently reworking whisper-cpp to make it more in-line with what llama-cpp does.
I also added ROCm support.
From my tests, the Vulkan backend is very slow (for some reason). It looks like some preprocessing steps are very expensive.

Here is my PR: https://github.com/NixOS/nixpkgs/pull/365033
